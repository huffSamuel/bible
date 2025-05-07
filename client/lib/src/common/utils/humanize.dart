import 'dart:math' as math;

const _exponents = ' KMGTP';

String humanizeBytes(int bytes) {
  if (bytes == 0) {
    return '0.00 B';
  }

  final exp = (math.log(bytes).floor() / math.log(1024)).toInt();

  return '${(bytes / math.pow(1024, exp)).toStringAsFixed(2)} ${_exponents[exp]}B';
}
