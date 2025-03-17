// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reader_text.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$readerTextHash() => r'c24be3e9ec60cfd3d4a3efaa2ae09eda06adafe6';

/// See also [readerText].
@ProviderFor(readerText)
final readerTextProvider = FutureProvider<String?>.internal(
  readerText,
  name: r'readerTextProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$readerTextHash,
  dependencies: <ProviderOrFamily>[
    currentBibleProvider,
    currentBookProvider,
    currentChapterProvider
  ],
  allTransitiveDependencies: <ProviderOrFamily>{
    currentBibleProvider,
    ...?currentBibleProvider.allTransitiveDependencies,
    currentBookProvider,
    ...?currentBookProvider.allTransitiveDependencies,
    currentChapterProvider,
    ...?currentChapterProvider.allTransitiveDependencies
  },
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ReaderTextRef = FutureProviderRef<String?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
