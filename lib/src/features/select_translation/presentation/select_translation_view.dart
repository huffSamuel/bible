import 'package:bible/src/common/common/meta_translation_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../extensions/build_context_extension.dart';

void showSelectTranslationDialog(BuildContext context) {
  showDialog(context: context, builder: (_) => SelectTranslationView());
}

class Translation {
  final String abbreviation;
  final String name;

  const Translation({required this.abbreviation, required this.name});
}

const translations = [
  Translation(abbreviation: 'KJV', name: 'King James Version'),
  Translation(abbreviation: 'ASV', name: 'American Standard Version'),
];

const availableTranslations = [
  Translation(abbreviation: 'NIV', name: 'New International Version'),
  Translation(abbreviation: 'ESV', name: 'English Standard Version'),
];

class SelectTranslationView extends StatelessWidget {
  const SelectTranslationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          FilledButton.tonalIcon(
              label: Text('English'),
              icon: Icon(Icons.language_rounded),
              onPressed: () {})
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ListTile(
              title: Text(
                'Downloaded',
                style: context.textTheme.headlineMedium,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _DownloadedTranslationListTile(
                  translation: translations[index],
                  isDownloaded: true,
                  onTap: () {
                    context
                        .read<MetaTranslationProvider>()
                        .selectTranslation(translations[index].abbreviation);

                    Navigator.of(context).pop();
                  }),
              childCount: translations.length,
            ),
          ),
          SliverToBoxAdapter(
            child: ListTile(
              title: Text(
                'Available',
                style: context.textTheme.headlineMedium,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _DownloadedTranslationListTile(
                translation: availableTranslations[index],
                onTap: () {},
              ),
              childCount: availableTranslations.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _DownloadedTranslationListTile extends StatelessWidget {
  final bool isDownloaded;
  final Translation translation;
  final VoidCallback onTap;

  const _DownloadedTranslationListTile({
    super.key,
    required this.translation,
    this.isDownloaded = false,
    required this.onTap,
  });

  void _onTap(BuildContext context) {
    if (!isDownloaded) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Downloading...')),
      );
    } else {
      onTap();
      // TODO: Select this translation and update meta
    }
  }

  @override
  Widget build(BuildContext context) => ListTile(
        title: Text(translation.abbreviation,
            style: TextStyle(fontWeight: FontWeight.w700)),
        leading: isDownloaded ? null : Icon(Icons.download_rounded),
        subtitle: Text(translation.name),
        trailing: IconButton(
          tooltip: 'About ${translation.abbreviation}',
          icon: Icon(Icons.info_outline_rounded),
          onPressed: () {},
        ),
        onTap: () => _onTap(context),
      );
}
