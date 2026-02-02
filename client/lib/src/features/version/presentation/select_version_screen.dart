import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common/data/bible_repository.dart';
import '../../../core/common/providers/current_bible.dart';
import '../logic/downloaded_bibles.dart';
import 'widgets/available_bible_list_tile.dart';
import 'widgets/downloaded_bible_list_tile.dart';

class SelectVersionScreen extends StatelessWidget {
  const SelectVersionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(title: Text('Version'), pinned: true, centerTitle: true),
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            sliver: SliverSectionHeader(title: 'Downloaded'),
          ),
          SliverDownloadedVersionsList(),
          // SliverPadding(
          //   padding: const EdgeInsets.symmetric(vertical: 8),
          //   sliver: SliverSectionHeader(title: 'Available for Download'),
          // ),
          // SliverAvailableVersionsList(versions: repo.getAvailable()),
        ],
      ),
    );
  }
}

class SliverSectionHeader extends StatelessWidget {
  final String title;

  const SliverSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: ListTile(
        dense: true,
        title: Text(
          title,
          style: TextStyle(
            inherit: true,
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class SliverDownloadedVersionsList extends ConsumerWidget {
  const SliverDownloadedVersionsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final versions = ref.watch(downloadedBiblesProvider);
    final currentBible = ref.watch(currentBibleProvider);

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final bible = versions[index];
        return DownloadedBibleListTile(
          bible: bible,
          currentBible: currentBible?.abbreviation,
        );
      }, childCount: versions.length),
    );
  }
}

class SliverAvailableVersionsList extends StatelessWidget {
  final List<AvailableBible> versions;

  const SliverAvailableVersionsList({super.key, required this.versions});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => AvailableBibleListTile(bible: versions[index]),
        childCount: versions.length,
      ),
    );
  }
}
