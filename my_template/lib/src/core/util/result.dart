///
/// Explicitly handle success and failure responses.
///
sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T) success,
    required R Function(String) failure,
  });
}

class ResultSuccess<T> extends Result<T> {
  ResultSuccess(this.value);

  final T value;

  @override
  R when<R>({
    required R Function(T p1) success,
    required R Function(String p1) failure,
  }) =>
      success(this.value);
}

class ResultFailure<T> extends Result<T> {
  ResultFailure(this.message);

  final String message;

  @override
  R when<R>({
    required R Function(T p1) success,
    required R Function(String p1) failure,
  }) =>
      failure(this.message);
}
