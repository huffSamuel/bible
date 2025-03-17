// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Bible _$BibleFromJson(Map<String, dynamic> json) {
  return _Bible.fromJson(json);
}

/// @nodoc
mixin _$Bible {
  String get abbreviation => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  List<Book> get books => throw _privateConstructorUsedError;

  /// Serializes this Bible to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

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
  $Res call(
      {String abbreviation, String language, String title, List<Book> books});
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
    Object? abbreviation = null,
    Object? language = null,
    Object? title = null,
    Object? books = null,
  }) {
    return _then(_value.copyWith(
      abbreviation: null == abbreviation
          ? _value.abbreviation
          : abbreviation // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      books: null == books
          ? _value.books
          : books // ignore: cast_nullable_to_non_nullable
              as List<Book>,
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
  $Res call(
      {String abbreviation, String language, String title, List<Book> books});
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
    Object? abbreviation = null,
    Object? language = null,
    Object? title = null,
    Object? books = null,
  }) {
    return _then(_$BibleImpl(
      abbreviation: null == abbreviation
          ? _value.abbreviation
          : abbreviation // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      books: null == books
          ? _value._books
          : books // ignore: cast_nullable_to_non_nullable
              as List<Book>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BibleImpl implements _Bible {
  const _$BibleImpl(
      {required this.abbreviation,
      required this.language,
      required this.title,
      required final List<Book> books})
      : _books = books;

  factory _$BibleImpl.fromJson(Map<String, dynamic> json) =>
      _$$BibleImplFromJson(json);

  @override
  final String abbreviation;
  @override
  final String language;
  @override
  final String title;
  final List<Book> _books;
  @override
  List<Book> get books {
    if (_books is EqualUnmodifiableListView) return _books;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_books);
  }

  @override
  String toString() {
    return 'Bible(abbreviation: $abbreviation, language: $language, title: $title, books: $books)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BibleImpl &&
            (identical(other.abbreviation, abbreviation) ||
                other.abbreviation == abbreviation) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality().equals(other._books, _books));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, abbreviation, language, title,
      const DeepCollectionEquality().hash(_books));

  /// Create a copy of Bible
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BibleImplCopyWith<_$BibleImpl> get copyWith =>
      __$$BibleImplCopyWithImpl<_$BibleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BibleImplToJson(
      this,
    );
  }
}

abstract class _Bible implements Bible {
  const factory _Bible(
      {required final String abbreviation,
      required final String language,
      required final String title,
      required final List<Book> books}) = _$BibleImpl;

  factory _Bible.fromJson(Map<String, dynamic> json) = _$BibleImpl.fromJson;

  @override
  String get abbreviation;
  @override
  String get language;
  @override
  String get title;
  @override
  List<Book> get books;

  /// Create a copy of Bible
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BibleImplCopyWith<_$BibleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
