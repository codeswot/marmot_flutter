import 'dart:async';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:marmot_dart/marmot_dart.dart';

import 'main.dart';

class ConversationPage extends StatefulWidget {
  const ConversationPage({
    super.key,
    required this.marmot,
    required this.account,
    required this.group,
  });

  final Marmot marmot;
  final AccountSummaryFfi account;
  final ChatListRowFfi group;

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  final _text = TextEditingController();
  final _images = <String, Future<MediaDownloadResultFfi>>{};
  TimelineMessagesSubscription? _timeline;
  StreamSubscription<TimelinePageFfi>? _sub;
  TimelinePageFfi? _page;
  TimelineMessageRecordFfi? _replyTo;

  String get _ref => widget.account.label;
  String get _group => widget.group.groupIdHex;

  @override
  void initState() {
    super.initState();
    _listen();
  }

  Future<void> _listen() async {
    final timeline = await widget.marmot.subscribeTimelineMessages(
      accountRef: _ref,
      groupIdHex: _group,
      limit: 30,
    );
    if (!mounted) {
      timeline.cancel();
      return;
    }
    _timeline = timeline;
    _sub = timeline.watch().listen(
      (page) => setState(() => _page = page),
      onError: (Object e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$e')));
        }
      },
    );
    // The stream carries changes only; the current window comes from snapshot().
    final first = await timeline.snapshot();
    if (mounted && _page == null && first != null) {
      setState(() => _page = first);
    }
  }

  @override
  void dispose() {
    _sub?.cancel(); // also cancels the upstream subscription
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() => guarded(context, () async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    final reply = _replyTo;
    if (reply == null) {
      await widget.marmot.sendText(
        accountRef: _ref,
        groupIdHex: _group,
        text: text,
      );
    } else {
      await widget.marmot.replyToMessage(
        accountRef: _ref,
        groupIdHex: _group,
        targetMessageId: reply.messageIdHex,
        text: text,
      );
    }
    _text.clear();
    setState(() => _replyTo = null);
  });

  Future<void> _sendImage() => guarded(context, () async {
    final picked = await FilePicker.platform.pickFiles(type: FileType.image);
    final file = picked?.files.single;
    if (file == null || file.path == null) return;
    final ext = file.extension?.toLowerCase() ?? 'png';
    final uploaded = await widget.marmot.uploadMediaFiles(
      accountRef: _ref,
      groupIdHex: _group,
      request: MediaFileUploadRequestFfi(
        attachments: [
          MediaFileUploadAttachmentRequestFfi(
            sourcePath: file.path!,
            fileName: file.name,
            mediaType: 'image/${ext == 'jpg' ? 'jpeg' : ext}',
          ),
        ],
        send: false,
      ),
      control: await MediaFileTransferControlFfi.newInstance(),
    );
    await widget.marmot.sendTaggedMedia(
      accountRef: _ref,
      groupIdHex: _group,
      attachments: [for (final a in uploaded.attachments) a.reference],
      tags: const [],
    );
  });

  Future<void> _older() => guarded(context, () async {
    final page = await _timeline!.paginateBackwards(count: 30);
    setState(() => _page = page);
  });

  Widget _media(TimelineMessageRecordFfi m) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final o in m.media)
        if (o case MediaAttachmentOutcomeFfi_Accepted(
          :final reference,
        ) when reference.mediaType.startsWith('image/'))
          FutureBuilder<MediaDownloadResultFfi>(
            future: _images.putIfAbsent(
              '${m.messageIdHex}/${reference.ciphertextSha256}',
              () => widget.marmot.downloadMedia(
                accountRef: _ref,
                groupIdHex: _group,
                reference: reference,
              ),
            ),
            builder: (context, snap) {
              if (snap.hasError) return Text('image failed: ${snap.error}');
              final Uint8List? bytes = snap.data?.plaintext;
              return bytes == null
                  ? const LinearProgressIndicator()
                  : Image.memory(bytes, height: 200);
            },
          ),
    ],
  );

  Widget _message(TimelineMessageRecordFfi m) {
    final mine = m.direction == 'sent';
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Card(
        color: mine ? Theme.of(context).colorScheme.primaryContainer : null,
        child: InkWell(
          onLongPress: () => setState(() => _replyTo = m),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (m.replyPreview != null)
                  Text(
                    '> ${m.replyPreview!.plaintext}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                _media(m),
                if (m.plaintext.isNotEmpty) Text(m.plaintext),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final r in m.reactions.byEmoji)
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Text('${r.emoji} ${r.count}'),
                      ),
                    IconButton(
                      tooltip: 'React',
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.thumb_up_outlined, size: 16),
                      onPressed: () => guarded(
                        context,
                        () => widget.marmot.reactToMessage(
                          accountRef: _ref,
                          groupIdHex: _group,
                          targetMessageId: m.messageIdHex,
                          emoji: '👍',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final page = _page;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.group.title.isEmpty
              ? widget.group.groupName
              : widget.group.title,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: page == null
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    children: [
                      if (page.hasMoreBefore)
                        TextButton(
                          onPressed: _older,
                          child: const Text('Load older'),
                        ),
                      for (final m in page.messages) _message(m),
                    ],
                  ),
          ),
          if (_replyTo != null)
            ListTile(
              dense: true,
              title: Text('Replying to: ${_replyTo!.plaintext}', maxLines: 1),
              trailing: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => setState(() => _replyTo = null),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Send image',
                  icon: const Icon(Icons.image),
                  onPressed: _sendImage,
                ),
                Expanded(
                  child: TextField(
                    controller: _text,
                    decoration: const InputDecoration(hintText: 'Message'),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                IconButton(
                  tooltip: 'Send',
                  icon: const Icon(Icons.send),
                  onPressed: _send,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
