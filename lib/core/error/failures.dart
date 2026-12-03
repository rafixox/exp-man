/// Failures returned by the data layer. The domain layer only ever
/// sees these — never raw platform exceptions.
abstract class Failure implements Exception {
  final String message;
  const Failure(this.message);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Could not read saved data.']);
}

class ImportFailure extends Failure {
  const ImportFailure([super.message = 'Could not read that file.']);
}
