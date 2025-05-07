import 'package:bible/src/common/ioc.dart';
import 'package:bible/src/common/service/file_system_service.dart';
import 'package:bible/src/common/utils/humanize.dart';
import 'package:bible/src/features/core/data/bible.dart';
import 'package:bible/src/features/core/presentation/coming_soon.dart';
import 'package:bible/src/features/reader/data/bible_repository.dart';
import 'package:flutter/material.dart';

class ManageOfflineVersionView extends StatelessWidget {
  final _repo = ioc<LocalBibleRepository>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Manage Downloaded Versions')),
      body: ListView(
        children: _repo
            .getAll()
            .map((x) => _OfflineVersionListTile(bible: x))
            .toList(),
      ),
    );
  }
}

class _OfflineVersionListTile extends StatelessWidget {
  final _svc = ioc<FileSystemService>();

  final Bible bible;

  _OfflineVersionListTile({super.key, required this.bible});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: FutureBuilder(
        future: _svc.getDirectory(bible.abbreviation),
        builder: (_, snapshot) {
          if (snapshot.hasData) {
            return RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyLarge,
                text: bible.abbreviation.toUpperCase(),
                children: [
                  TextSpan(
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                    text: ' (${humanizeBytes(snapshot.data!)})',
                  ),
                ],
              ),
            );
          }

          return SizedBox();
        },
      ),
      subtitle: Text(bible.title, style: TextStyle(fontSize: 12)),
      trailing: bible.abbreviation == 'kjv'
          ? null
          : TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              iconAlignment: IconAlignment.end,
              label: Text('Remove'),
              icon: Icon(Icons.close),
              onPressed: () => showComingSoon(context),
            ),
    );
  }
}
