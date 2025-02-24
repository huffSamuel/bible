// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meta_book.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Bible {
  /// The unique ID of this translation
  int get id => throw _privateConstructorUsedError;

  /// The name of this translation.
  /// Example: `King James Version`
  String get name => throw _privateConstructorUsedError;

  /// The abbreviation of this translation.
  /// Example: `KJV`
  String get abbreviation => throw _privateConstructorUsedError;

  /// The list of books in this translation.
  List<MetaBook>? get books => throw _privateConstructorUsedError;

  /// Create a copy of Bible
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BibleCopyWith<Bible> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BibleCopyWith<$Res> {
  factory $BibleCopyWith(Bible value, $Res Function(Bible) then) =
      _$BibleCopyWithImpl<$Res, Bible>;
  @useResult
  $Res call({int id, String name, String abbreviation, List<MetaBook>? books});
}

/// @nodoc
class _$BibleCopyWithImpl<$Res, $Val extends Bible>
    implements $BibleCopyWith<$Res> {
  _$BibleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Bible
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? abbreviation = null,
    Object? books = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      abbreviation: null == abbreviation
          ? _value.abbreviation
          : abbreviation // ignore: cast_nullable_to_non_nullable
              as String,
      books: freezed == books
          ? _value.books
          : books // ignore: cast_nullable_to_non_nullable
              as List<MetaBook>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BibleImplCopyWith<$Res> implements $BibleCopyWith<$Res> {
  factory _$$BibleImplCopyWith(
          _$BibleImpl value, $Res Function(_$BibleImpl) then) =
      __$$BibleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String abbreviation, List<MetaBook>? books});
}

/// @nodoc
class __$$BibleImplCopyWithImpl<$Res>
    extends _$BibleCopyWithImpl<$Res, _$BibleImpl>
    implements _$$BibleImplCopyWith<$Res> {
  __$$BibleImplCopyWithImpl(
      _$BibleImpl _value, $Res Function(_$BibleImpl) _then)
      : super(_value, _then);

  /// Create a copy of Bible
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? abbreviation = null,
    Object? books = freezed,
  }) {
    return _then(_$BibleImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      abbreviation: null == abbreviation
          ? _value.abbreviation
          : abbreviation // ignore: cast_nullable_to_non_nullable
              as String,
      books: freezed == books
          ? _value._books
          : books // ignore: cast_nullable_to_non_nullable
              as List<MetaBook>?,
    ));
  }
}

/// @nodoc

class _$BibleImpl implements _Bible {
  const _$BibleImpl(
      {required this.id,
      required this.name,
      required this.abbreviation,
      final List<MetaBook>? books})
      : _books = books;

  /// The unique ID of this translation
  @override
  final int id;

  /// The name of this translation.
  /// Example: `King James Version`
  @override
  final String name;

  /// The abbreviation of this translation.
  /// Example: `KJV`
  @override
  final String abbreviation;

  /// The list of books in this translation.
  final List<MetaBook>? _books;

  /// The list of books in this translation.
  @override
  List<MetaBook>? get books {
    final value = _books;
    if (value == null) return null;
    if (_books is EqualUnmodifiableListView) return _books;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Bible(id: $id, name: $name, abbreviation: $abbreviation, books: $books)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BibleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.abbreviation, abbreviation) ||
                other.abbreviation == abbreviation) &&
            const DeepCollectionEquality().equals(other._books, _books));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, abbreviation,
      const DeepCollectionEquality().hash(_books));

  /// Create a copy of Bible
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BibleImplCopyWith<_$BibleImpl> get copyWith =>
      __$$BibleImplCopyWithImpl<_$BibleImpl>(this, _$identity);
}

abstract class _Bible implements Bible {
  const factory _Bible(
      {required final int id,
      required final String name,
      required final String abbreviation,
      final List<MetaBook>? books}) = _$BibleImpl;

  /// The unique ID of this translation
  @override
  int get id;

  /// The name of this translation.
  /// Example: `King James Version`
  @override
  String get name;

  /// The abbreviation of this translation.
  /// Example: `KJV`
  @override
  String get abbreviation;

  /// The list of books in this translation.
  @override
  List<MetaBook>? get books;

  /// Create a copy of Bible
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BibleImplCopyWith<_$BibleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MetaBook {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  List<MetaChapter> get chapters => throw _privateConstructorUsedError;

  /// Create a copy of MetaBook
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetaBookCopyWith<MetaBook> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetaBookCopyWith<$Res> {
  factory $MetaBookCopyWith(MetaBook value, $Res Function(MetaBook) then) =
      _$MetaBookCopyWithImpl<$Res, MetaBook>;
  @useResult
  $Res call({String id, String title, List<MetaChapter> chapters});
}

/// @nodoc
class _$MetaBookCopyWithImpl<$Res, $Val extends MetaBook>
    implements $MetaBookCopyWith<$Res> {
  _$MetaBookCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MetaBook
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? chapters = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      chapters: null == chapters
          ? _value.chapters
          : chapters // ignore: cast_nullable_to_non_nullable
              as List<MetaChapter>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetaBookImplCopyWith<$Res>
    implements $MetaBookCopyWith<$Res> {
  factory _$$MetaBookImplCopyWith(
          _$MetaBookImpl value, $Res Function(_$MetaBookImpl) then) =
      __$$MetaBookImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String title, List<MetaChapter> chapters});
}

/// @nodoc
class __$$MetaBookImplCopyWithImpl<$Res>
    extends _$MetaBookCopyWithImpl<$Res, _$MetaBookImpl>
    implements _$$MetaBookImplCopyWith<$Res> {
  __$$MetaBookImplCopyWithImpl(
      _$MetaBookImpl _value, $Res Function(_$MetaBookImpl) _then)
      : super(_value, _then);

  /// Create a copy of MetaBook
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? chapters = null,
  }) {
    return _then(_$MetaBookImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      chapters: null == chapters
          ? _value._chapters
          : chapters // ignore: cast_nullable_to_non_nullable
              as List<MetaChapter>,
    ));
  }
}

/// @nodoc

class _$MetaBookImpl implements _MetaBook {
  const _$MetaBookImpl(
      {required this.id,
      required this.title,
      required final List<MetaChapter> chapters})
      : _chapters = chapters;

  @override
  final String id;
  @override
  final String title;
  final List<MetaChapter> _chapters;
  @override
  List<MetaChapter> get chapters {
    if (_chapters is EqualUnmodifiableListView) return _chapters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_chapters);
  }

  @override
  String toString() {
    return 'MetaBook(id: $id, title: $title, chapters: $chapters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetaBookImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality().equals(other._chapters, _chapters));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, title, const DeepCollectionEquality().hash(_chapters));

  /// Create a copy of MetaBook
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetaBookImplCopyWith<_$MetaBookImpl> get copyWith =>
      __$$MetaBookImplCopyWithImpl<_$MetaBookImpl>(this, _$identity);
}

abstract class _MetaBook implements MetaBook {
  const factory _MetaBook(
      {required final String id,
      required final String title,
      required final List<MetaChapter> chapters}) = _$MetaBookImpl;

  @override
  String get id;
  @override
  String get title;
  @override
  List<MetaChapter> get chapters;

  /// Create a copy of MetaBook
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetaBookImplCopyWith<_$MetaBookImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MetaChapter {
  int get index => throw _privateConstructorUsedError;
  int get verses => throw _privateConstructorUsedError;

  /// Create a copy of MetaChapter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetaChapterCopyWith<MetaChapter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetaChapterCopyWith<$Res> {
  factory $MetaChapterCopyWith(
          MetaChapter value, $Res Function(MetaChapter) then) =
      _$MetaChapterCopyWithImpl<$Res, MetaChapter>;
  @useResult
  $Res call({int index, int verses});
}

/// @nodoc
class _$MetaChapterCopyWithImpl<$Res, $Val extends MetaChapter>
    implements $MetaChapterCopyWith<$Res> {
  _$MetaChapterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MetaChapter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
    Object? verses = null,
  }) {
    return _then(_value.copyWith(
      index: null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      verses: null == verses
          ? _value.verses
          : verses // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetaChapterImplCopyWith<$Res>
    implements $MetaChapterCopyWith<$Res> {
  factory _$$MetaChapterImplCopyWith(
          _$MetaChapterImpl value, $Res Function(_$MetaChapterImpl) then) =
      __$$MetaChapterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int index, int verses});
}

/// @nodoc
class __$$MetaChapterImplCopyWithImpl<$Res>
    extends _$MetaChapterCopyWithImpl<$Res, _$MetaChapterImpl>
    implements _$$MetaChapterImplCopyWith<$Res> {
  __$$MetaChapterImplCopyWithImpl(
      _$MetaChapterImpl _value, $Res Function(_$MetaChapterImpl) _then)
      : super(_value, _then);

  /// Create a copy of MetaChapter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
    Object? verses = null,
  }) {
    return _then(_$MetaChapterImpl(
      index: null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      verses: null == verses
          ? _value.verses
          : verses // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$MetaChapterImpl implements _MetaChapter {
  const _$MetaChapterImpl({required this.index, required this.verses});

  @override
  final int index;
  @override
  final int verses;

  @override
  String toString() {
    return 'MetaChapter(index: $index, verses: $verses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetaChapterImpl &&
            (identical(other.index, index) || other.index == index) &&
            (identical(other.verses, verses) || other.verses == verses));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index, verses);

  /// Create a copy of MetaChapter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetaChapterImplCopyWith<_$MetaChapterImpl> get copyWith =>
      __$$MetaChapterImplCopyWithImpl<_$MetaChapterImpl>(this, _$identity);
}

abstract class _MetaChapter implements MetaChapter {
  const factory _MetaChapter(
      {required final int index,
      required final int verses}) = _$MetaChapterImpl;

  @override
  int get index;
  @override
  int get verses;

  /// Create a copy of MetaChapter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetaChapterImplCopyWith<_$MetaChapterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
