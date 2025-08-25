class Result<T> {
  final T? data;
  final String? error;
  const Result._(this.data, this.error);
  factory Result.ok(T data) => Result._(data, null);
  factory Result.fail(String code) => Result._(null, code);
  bool get isOk => error == null;
}
