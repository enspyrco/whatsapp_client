// The one line of work that loads and saves Signal sessions and pre-keys.
import '../connection/connection.dart' show ConnectionClosed;

/// Runs work one piece after another, for as long as its session lives.
final class SessionStrand {
  Future<void> _last = Future.value();
  bool _closed = false;

  /// Runs [work] once the work before it is done. Once [close] has been
  /// called, fails with [ConnectionClosed] and runs nothing.
  Future<T> run<T>(Future<T> Function() work) {
    if (_closed) return Future.error(const ConnectionClosed());
    final done = _last.then((_) => work());
    _last = done.then<void>((_) {}, onError: (Object _) {});
    return done;
  }

  /// Takes no more work, and completes once the work already taken is
  /// done: after it, nothing on this strand runs again.
  Future<void> close() {
    _closed = true;
    return _last;
  }
}
