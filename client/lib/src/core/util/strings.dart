class Strings {
  static bool equalsIgnoreCase(String? a, String? b) {
    return (a == null && b == null) ||
        (a != null && b != null && a.toLowerCase() == b.toLowerCase());
  }

  static bool containsIgnoreCase(String str, String pattern) {
    return str.toLowerCase().contains(pattern.toLowerCase());
  }
}
