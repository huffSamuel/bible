import 'package:bible/data/bible/notes_repository.dart';
import 'package:provider/provider.dart';

final notesRepositoryProvider = Provider(
  create: (_) => NotesRepository(),
);
