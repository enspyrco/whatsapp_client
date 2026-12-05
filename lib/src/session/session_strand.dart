// The one line of work that loads and saves Signal sessions and pre-keys,
// and the only holder of this connection's lease on the retry record.
import 'retry_receipt_records.dart';

/// Runs work one piece after another. This connection's lease on the retry
/// record is handed to each piece as an argument and held nowhere else, so
/// nothing running outside this strand can read or change the record.
final class SessionStrand {
  SessionStrand(this._records);

  final RetryRecordsLease _records;
  Future<void> _last = Future.value();

  /// Runs [work] once the work before it is done.
  Future<T> run<T>(Future<T> Function(RetryRecordsLease records) work) {
    final done = _last.then((_) => work(_records));
    _last = done.then<void>((_) {}, onError: (Object _) {});
    return done;
  }
}
