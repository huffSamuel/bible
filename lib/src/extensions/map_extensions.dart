extension MapIterableExtensions<TKey, TValue> on Map<TKey, List<TValue>> {
  safeAdd(TKey key, TValue value) {
    putIfAbsent(key, () => List.empty(growable: true));

    this[key]!.add(value);
  }
}
