import 'dart:async';

final _receiving = Expando<bool>();

/// [open] for a `watch()` or `watchUpdates()` on [handle]: upstream wants one receive loop per
/// handle, and a second loop would split its updates, so a second claim fails, even after the
/// first stream has ended.
Future<S> claimWatch<S extends Object>(S handle) async {
  if (_receiving[handle] == true) {
    throw StateError(
      '${handle.runtimeType} was already watched; a handle serves one stream',
    );
  }
  _receiving[handle] = true;
  return handle;
}

/// Backs every generated `watch()`: [open] the subscription, then [next] until it returns null.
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
  final loopDone = Completer<void>();
  var cancelled = false;
  void cancelOnce(S s) {
    if (cancelled) return;
    cancelled = true;
    cancel(s);
  }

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
        cancelOnce(s);
      }
    } catch (e, st) {
      if (!stopped) out.addError(e, st);
    } finally {
      stopped = true;
      loopDone.complete();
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
      if (s != null && !loopDone.isCompleted) cancelOnce(s);
      if (!resumed.isCompleted) resumed.complete();
      // Completes once the loop has finished, so callers can await it.
      return loopDone.future;
    },
  );
  return out.stream;
}
