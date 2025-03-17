void invariant(bool expression, {dynamic message}) {
  if (!expression) {
    throw InvariantError(_resolveMessage(message));
  }
}

class InvariantError extends Error {
  final String? message;

  InvariantError(this.message);

  @override
  String toString() {
    return message ?? 'Invariant error';
  }
}

String? _resolveMessage(dynamic message) {
  if (message is Function) {
    return message();
  }

  return message?.toString();
}
