import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/common/data/bible_repository.dart';
import '../../../../core/util/humanize.dart';
import '../../logic/downloaded_bibles.dart';

class AvailableBibleListTile extends ConsumerWidget {
  final AvailableBible bible;

  const AvailableBibleListTile({super.key, required this.bible});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(downloadedBiblesProvider.notifier);

    return Column(
      children: [
        ListTile(
          dense: true,
          isThreeLine: true,
          onLongPress: () {},
          onTap: () {},
          title: Text(
            bible.abbreviation,
            style: TextStyle(inherit: true, fontSize: 16),
          ),
          subtitle: Text(bible.name),
          trailing: Text(Humanize.toBytes(bible.size)),
          titleAlignment: ListTileTitleAlignment.center,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: LinearProgressIndicator(color: Colors.blue[700]),
        ),
      ],
    );
  }
}
