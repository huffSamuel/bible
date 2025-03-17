import 'package:bible/src/features/wip/bible/data/bible_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:usfm/usfm.dart' as usfm;
import 'package:usfm_flutter/usfm_flutter.dart';

import '../../../select_version/presentation/select_translation_button.dart';
import 'dan.dart';

class _ReaderAppBar extends StatelessWidget {
  final VoidCallback showBottomSheet;

  const _ReaderAppBar({required this.showBottomSheet});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      forceMaterialTransparency: true,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      snap: true,
      actions: [
        IconButton.filledTonal(
          onPressed: showBottomSheet,
          icon: const Icon(
            Icons.text_fields_rounded,
          ),
        ),
        const SizedBox(width: 4.0),
        SelectTranslationButton(),
        const SizedBox(width: 4.0),
      ],
      floating: true,
    );
  }
}

class BiblePage extends ConsumerWidget {
  const BiblePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = ref.watch(bibleTextProvider);

    return text.map(
      data: (v) => CustomScrollView(
        slivers: [
          _ReaderAppBar(showBottomSheet: () {}),
          SliverToBoxAdapter(
              child: Usfm(
            data: v.value,
            styleSheet: StyleSheet(
              v: MarkerStyle(
                  style: TextStyle(
                      fontWeight: FontWeight.w300,
                      color: Colors.grey[500],
                      fontFeatures: [
                    FontFeature.superscripts(),
                  ])),
              textScaler: TextScaler.linear(1.0),
              selectionStyle: {
                WidgetState.hovered: TextStyle(
                  backgroundColor: Colors.lightBlue[100],
                ),
                WidgetState.selected: const TextStyle(
                  decoration: TextDecoration.underline,
                ),
              },
            ),
            builders: {
              'id': NoBuildElementBuilder(),
              'toc1': NoBuildElementBuilder(),
              'toc2': NoBuildElementBuilder(),
              'toc3': NoBuildElementBuilder(),
              'ide': NoBuildElementBuilder(),
              'h': NoBuildElementBuilder(),
              'c': ChapterElementBuilder(),
            },
          ))
        ],
      ),
      loading: (_) => Container(),
      error: (e) => Container(),
    );
  }
}

class NoBuildElementBuilder extends UsfmElementBuilder {
  @override
  bool build() => false;
}

class ChapterElementBuilder extends UsfmElementBuilder {
  @override
  InlineSpan visitText(
    usfm.Node text,
    BuildContext context,
  ) {
    final style = DefaultTextStyle.of(context).style;

    return WidgetSpan(
      child: Container(
        padding: EdgeInsets.only(top: text.text == '1' ? 0 : 12),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Chapter',
              style: style.copyWith(fontSize: 22),
            ),
            Text(
              text.text!,
              style: style.copyWith(
                fontSize: 28,
                color: const Color.fromARGB(255, 122, 122, 122),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
