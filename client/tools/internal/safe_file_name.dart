import 'package:bible/src/common/invariant/invariant.dart';

import 'data/book_name_map.dart';

String bookCode(String name) {
  var abbreviation = bookNameMap[name];

  invariant(abbreviation != null, message: 'Unknown book $name');
  
  return abbreviation!;
}
