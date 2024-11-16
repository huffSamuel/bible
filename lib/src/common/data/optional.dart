class Optional<T> {
  final T? value;

  Optional._({this.value});

  factory Optional.none() {
    return Optional._();
  }

  factory Optional.some(T value) {
    return Optional._(value: value);
  }
}