import 'package:provider/provider.dart';

import 'object_box.dart';

Provider<ObjectBox> objectBoxProvider(
  ObjectBox objectBox,
) =>
    Provider<ObjectBox>(
      create: (_) => objectBox,
    );
