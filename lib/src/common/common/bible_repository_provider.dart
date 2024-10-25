import 'package:provider/provider.dart';

import '../../features/bible/translations/data/translation_repository.dart';

final bibleRepositoryProvider = Provider(
  create: (_) => TranslationRepository(),
);
