sealed class CubitState<T> {
  const CubitState();
}

final class InitialState<T> extends CubitState<T> {
  const InitialState();
}

final class LoadingState<T> extends CubitState<T> {
  const LoadingState();
}

final class SuccessState<T> extends CubitState<T> {
  const SuccessState({
    required this.data,
  });

  final T data;
}

final class FailureState<T> extends CubitState<T> {
  const FailureState({
    required this.message,
  });

  final String message;
}
