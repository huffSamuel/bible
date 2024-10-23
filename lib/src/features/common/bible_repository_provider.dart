import 'package:provider/provider.dart';

import '../bible/data/bible_repository.dart';

final bibleRepositoryProvider = Provider(
  create: (_) => BibleRepository(),
);
