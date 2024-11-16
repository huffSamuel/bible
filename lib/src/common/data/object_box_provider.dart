import 'package:bible/src/common/data/object_box.dart';
import 'package:provider/provider.dart';

Provider<ObjectBox> objectBoxProvider(
  ObjectBox objectBox,
) =>
    Provider<ObjectBox>(
      create: (_) => objectBox,
    );
