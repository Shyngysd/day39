/// Result класс для обработки успеха и ошибок
sealed class Result<T> {
  const Result();

  R fold<R>(
    R Function(Failure failure) onFailure,
    R Function(T success) onSuccess,
  );
}

/// Успешный результат
class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  R fold<R>(
    R Function(Failure failure) onFailure,
    R Function(T success) onSuccess,
  ) {
    return onSuccess(data);
  }
}

/// Результат с ошибкой
class Failure<T> extends Result<T> {
  final String message;

  const Failure(this.message);

  @override
  R fold<R>(
    R Function(Failure failure) onFailure,
    R Function(T success) onSuccess,
  ) {
    return onFailure(this);
  }
}
