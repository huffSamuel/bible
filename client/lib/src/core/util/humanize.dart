class Humanize {
  static String toBytes(double value) {
    return '${(value / 1024 / 1024).toStringAsPrecision(2)}MB';
  }
}