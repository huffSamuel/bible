import 'package:bible/src/features/bible/reader2/presentation/dan.dart';
import 'package:bible/src/features/select_version/presentation/select_translation_button.dart';
import 'package:flutter/material.dart';
import 'package:usfm_flutter/usfm_flutter.dart';
import 'package:usfm/usfm.dart' as usfm;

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


class BiblePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _ReaderAppBar(showBottomSheet: () {}),
        SliverToBoxAdapter(
            child: Usfm(
          data: psalms,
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
