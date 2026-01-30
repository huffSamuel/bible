import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/common/data/bible_repository.dart';
import '../../../core/common/entities/bible.dart';

part 'current_bible.g.dart';

@Riverpod(keepAlive: true)
class CurrentBible extends _$CurrentBible {
  @override
  Bible? build() {
    _init();

    return null;
  }

  Future<void> _init() async {
    final metaText = await rootBundle.loadString('assets/text/kjv/meta.json');

    state = Bible.fromJson(jsonDecode(metaText));
  }
  
  Future<void> select(DownloadedBible bible) async {
    final metaText = await rootBundle.loadString('assets/text/${bible.abbreviation.toLowerCase()}/meta.json');
    final repo = BibleRepository();
    repo.setActive(bible.abbreviation);

    state = Bible.fromJson(jsonDecode(metaText));
  }
}