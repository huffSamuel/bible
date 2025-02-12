
import 'file_system_service.dart';

class TextService {
  final fileSystem = FileSystemService();

  Future<bool> has(List<String> segments) async {
    final file = await fileSystem.getFileHandle(['text', ...segments]);

    return await file.exists();
  }

  Future<String> get(List<String> segments) async {
    final file = await fileSystem.getFileHandle(['text', ...segments]);

    return await file.readAsString();
  }
}