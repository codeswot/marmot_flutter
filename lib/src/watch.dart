import 'dart:async';

/// Backs every generated `watch*`: [open] the subscription, then [next] until it returns null.
///
/// - The loop ends on `null` (subscription cancelled or the app shut down).
/// - Cancelling the listener calls [cancel] at once, so a pending [next] returns without waiting
///   for an event; if [open] has not resolved yet, the subscription is cancelled when it does.
/// - An error from [open] or [next] is delivered to the stream, which then ends (upstream ends
///   a subscription on error too; nothing is swallowed).
/// - [cancel] also runs when the loop ends for any reason. Pausing the listener pauses the loop.
/// - [snapshot], when given, is called once before the first [next] (upstream's contract) and a
///   non-null result is emitted first.
/// - [release], when given, runs exactly once after the loop has fully finished (never while a
///   [next] is in flight). Pass it only for a handle [open] created; a caller-owned handle is the
///   caller's to dispose. Cancelling the listener returns a future that completes after [release].
Stream<T> watchStream<S, T extends Object>(
  Future<S> Function() open,
  void Function(S) cancel,
  Future<T?> Function(S) next, {
  Future<T?> Function(S)? snapshot,
  void Function(S)? release,
}) {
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
        if (snapshot != null && !stopped) {
          final first = await snapshot(s);
          if (first != null && !stopped) out.add(first);
        }
        while (!stopped) {
          final v = await next(s);
          if (v == null || stopped) break;
          out.add(v);
          await resumed.future;
        }
      } finally {
        try {
          cancelOnce(s);
        } finally {
          release?.call(s);
        }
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
      // Completes once the loop has finished (and [release] has run), so callers can await it.
      return loopDone.future;
    },
  );
  return out.stream;
}
