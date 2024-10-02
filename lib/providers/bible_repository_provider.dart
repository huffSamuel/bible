import 'package:provider/provider.dart';

import '../data/bible/bible_repository.dart';

final bibleRepositoryProvider = Provider(
  create: (_) => BibleRepository(),
);
