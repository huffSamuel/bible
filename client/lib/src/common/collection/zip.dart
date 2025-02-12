List<T> zip<T>(List<T> a, List<T> b) {
  assert(a.length == b.length, 'Collection lengths must be equal');

  List<T> z = [];

  for (int i = 0; i < a.length; ++i) {
    z.add(a[i]);
    z.add(b[i]);
  }

  return z;
}