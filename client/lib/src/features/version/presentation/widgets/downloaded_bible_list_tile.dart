import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import '../../../../core/common/data/bible_repository.dart';
import '../../../../core/util/strings.dart';
import '../../../../core/common/providers/current_bible.dart';
import '../../logic/downloaded_bibles.dart';

class DownloadedBibleListTile extends ConsumerWidget {
  final DownloadedBible bible;
  final String? currentBible;

  const DownloadedBibleListTile({
    super.key,
    required this.bible,
    required this.currentBible,
  });

  Future<void> _confirmDelete(
    BuildContext context,
    VoidCallback onConfirm,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return ConfirmDeleteDialog(bible: bible);
      },
    );

    if (result == true) {
      onConfirm();
    }
  }

  void _onLongPress(BuildContext context, DownloadedBibles notifier) {
    if (bible.source == Source.assets) {
      showDialog(
        context: context,
        builder: (_) => CannotDeleteDialog(bible: bible),
      );
    } else {
      _confirmDelete(context, () => notifier.delete(bible.abbreviation));
    }
  }

  void _onTap(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(currentBibleProvider.notifier);

    notifier.select(bible).then((_) {
      if (!context.mounted) {
        return;
      }

      Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(downloadedBiblesProvider.notifier);

    final color =
        Strings.equalsIgnoreCase(bible.abbreviation, currentBible)
        ? Colors.blue[700]
        : null;

    return ListTile(
      dense: true,
      onLongPress: () => _onLongPress(context, notifier),
      onTap: () => _onTap(context, ref),
      title: Text(
        bible.abbreviation.toUpperCase(),
        style: TextStyle(inherit: true, fontSize: 16, color: color),
      ),
      subtitle: Text(bible.name, style: TextStyle(inherit: true, color: color)),
      trailing: IconButton(
        icon: Icon(LineAwesomeIcons.info_circle_solid),
        onPressed: () {},
      ),
    );
  }
}

class ConfirmDeleteDialog extends StatelessWidget {
  final DownloadedBible bible;

  const ConfirmDeleteDialog({super.key, required this.bible});

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      contentPadding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 24.0),
          child: Column(
            children: [
              Text(
                'Delete ${bible.abbreviation}?',
                style: TextStyle(
                  inherit: true,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Are you sure you want to remove the ${bible.name} from your device? You can download it again later.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        SizedBox(height: 24),
        Divider(height: 1, thickness: 1),
        TextButton(
          child: Text(
            'Delete',
            style: TextStyle(
              inherit: true,
              color: Colors.red,
              fontWeight: FontWeight.w700,
            ),
          ),
          onPressed: () => Navigator.of(context).pop(true),
        ),
        Divider(height: 1, thickness: 1),
        TextButton(
          child: Text(
            'Cancel',
            style: TextStyle(inherit: true, fontWeight: FontWeight.w700),
          ),
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}

class CannotDeleteDialog extends StatelessWidget {
  final DownloadedBible bible;

  const CannotDeleteDialog({super.key, required this.bible});

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      contentPadding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 24.0),
          child: Column(
            children: [
              Text(
                'Cannot Delete ${bible.abbreviation}',
                style: TextStyle(
                  inherit: true,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'The ${bible.name} is bundled with this app and cannot be removed from your device.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        SizedBox(height: 24),
        Divider(height: 1, thickness: 1),
        TextButton(
          child: Text(
            'Okay',
            style: TextStyle(inherit: true, fontWeight: FontWeight.w700),
          ),
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}
