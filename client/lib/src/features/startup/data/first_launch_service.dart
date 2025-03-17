import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

@injectable
class FirstLaunchService {
  Future<void> _copyFiles(Directory dest) async {
    final source = Directory('assets/text');

    for (final subdir
        in source.listSync(followLinks: false).whereType<Directory>()) {
      for (final f in subdir.listSync(followLinks: false).whereType<File>()) {
        final segments = f.path.split('/');

        if (!segments.last.endsWith('.usfm')) {
          continue;
        }

        final target = File(
          path.join(
            dest.path,
            segments[segments.length - 2],
            segments.last,
          ),
        );

        if (!(await target.parent.exists())) {
          await target.create(recursive: true);
        }

        await target.writeAsBytes(await f.readAsBytes());
      }
    }
  }

  Future<void> maybeInit() async {
    // TODO: This needs to compare some hash file
    final supportDir = await getApplicationSupportDirectory();
    final dest = Directory(path.join(supportDir.path, 'text'));

    if (await dest.exists()) {
      return;
    }

    await _copyFiles(dest);
  }
}
