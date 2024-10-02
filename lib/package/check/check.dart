void check(bool expression, {dynamic message}) {
  if (!expression) {
    throw CheckError(_resolveMessage(message));
  }
}

class CheckError extends Error {
  final String? message;

  CheckError(this.message);
}

String? _resolveMessage(dynamic message) {
  if (message is Function) {
    return message();
  }

  return message?.toString();
}
