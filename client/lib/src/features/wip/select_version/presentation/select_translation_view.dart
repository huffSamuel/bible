import 'package:bible/src/common/ioc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../extensions/build_context_extension.dart';
import '../data/version_repository.dart';
import '../domain/bible_version.dart';

void showSelectTranslationDialog(BuildContext context) {
  showDialog(context: context, builder: (_) => SelectTranslationView());
}

class SelectTranslationView extends ConsumerWidget {
  const SelectTranslationView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ioc<VersionRepository>();

    final translations = repo.getOnDevice();
    final allTranslations = repo.getAll();
    final availableTranslations =
        allTranslations.where((x) => !translations.contains(x)).toList();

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
            onPressed: () {},
          )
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
                    // context
                    //     .read<BibleProvider>()
                    //     .selectVersion(translations[index].id);

                    // Navigator.of(context).pop();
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
  final MetaBible translation;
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
        subtitle: Text(translation.title),
        trailing: IconButton(
          tooltip: 'About ${translation.abbreviation}',
          icon: Icon(Icons.info_outline_rounded),
          onPressed: () {},
        ),
        onTap: () => _onTap(context),
      );
}
