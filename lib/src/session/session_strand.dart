// The one line of work that loads and saves Signal sessions and pre-keys,
// and the only holder of this connection's lease on the retry record.
import '../connection/connection.dart' show ConnectionClosed;
import 'retry_receipt_records.dart';

/// Runs work one piece after another, for as long as its session lives.
/// This connection's lease on the retry record is handed to each piece as
/// an argument and held nowhere else, so nothing running outside this
/// strand can read or change the record.
final class SessionStrand {
  SessionStrand(this._records);

  final RetryRecordsLease _records;
  Future<void> _last = Future.value();
  bool _closed = false;

  /// Runs [work] once the work before it is done. Once [close] has been
  /// called, fails with [ConnectionClosed] and runs nothing.
  Future<T> run<T>(Future<T> Function(RetryRecordsLease records) work) {
    if (_closed) return Future.error(const ConnectionClosed());
    final done = _last.then((_) => work(_records));
    _last = done.then<void>((_) {}, onError: (Object _) {});
    return done;
  }

  /// Takes no more work, and completes once the work already taken is
  /// done: after it, nothing holding this strand's lease runs again.
  Future<void> close() {
    _closed = true;
    return _last;
  }
}
