import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AssetManifestService {
  List<String>? _assets;

  Future<List<String>> getManifest() async {
    _assets ??= await _loadManifest();

    return _assets!;
  }

  Future<List<String>> _loadManifest() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    return manifest.listAssets();
  }
}
