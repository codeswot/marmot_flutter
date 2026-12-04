import 'dart:async';

/// Backs every generated `watch*`: [open] the subscription, then [next] until it returns null.
///
/// - The loop ends on `null` (subscription cancelled or the app shut down).
/// - Cancelling the listener calls [cancel] at once, so a pending [next] returns without waiting
///   for an event; if [open] has not resolved yet, the subscription is cancelled when it does.
/// - An error from [open] or [next] is delivered to the stream, which then ends (upstream ends
///   a subscription on error too; nothing is swallowed).
/// - [cancel] also runs when the loop ends for any reason. Pausing the listener pauses the loop.
Stream<T> watchStream<S, T extends Object>(
  Future<S> Function() open,
  void Function(S) cancel,
  Future<T?> Function(S) next,
) {
  late final StreamController<T> out;
  S? sub;
  var stopped = false;
  var resumed = Completer<void>()..complete();

  Future<void> run() async {
    try {
      final s = await open();
      sub = s;
      try {
        while (!stopped) {
          final v = await next(s);
          if (v == null || stopped) break;
          out.add(v);
          await resumed.future;
        }
      } finally {
        cancel(s);
      }
    } catch (e, st) {
      if (!stopped) out.addError(e, st);
    } finally {
      stopped = true;
      await out.close();
    }
  }

  out = StreamController<T>(
    onListen: run,
    onPause: () => resumed = Completer<void>(),
    onResume: () => resumed.complete(),
    onCancel: () {
      stopped = true;
      final s = sub;
      if (s != null) cancel(s);
      if (!resumed.isCompleted) resumed.complete();
    },
  );
  return out.stream;
}
