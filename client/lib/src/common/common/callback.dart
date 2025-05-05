typedef Callback<T> = void Function(T);
typedef Callback2<T, T2> = void Function(T, T2);

typedef AsyncCallback<T> = Future<void> Function(T);