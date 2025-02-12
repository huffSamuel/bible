import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../invariant/invariant.dart';

class DownloadService {
  Future<Uint8List> download(
    Uri uri,
    void Function(double progress) onProgress,
  ) async {
    final request = http.Request('get', uri);
    final response = await http.Client().send(request);

    final total = response.contentLength ?? 0;

    invariant(total > 0);

    var received = 0;
    var bytes = <int>[];

    response.stream.listen((value) {
      bytes.addAll(value);
      received += value.length;

      onProgress(received / total);
    });

    return Uint8List.fromList(bytes);
  }
}
