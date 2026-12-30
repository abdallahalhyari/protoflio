/// Base contract for synchronous domain use cases.
abstract class UseCase<T, Params> {
  T call(Params params);
}

/// Represents a parameterless invocation for use cases.
class NoParams {
  const NoParams();
}
