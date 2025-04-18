import 'package:injectable/injectable.dart';

import '../../../common/ioc.dart';
import '../../../extensions/date_time.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class LastInteractionRepository {
  final _sharedPreferences = ioc<SharedPreferences>();

  DateTime? get() {
    final value = _sharedPreferences.getString('last_interaction_date');

    if (value == null) {
      return null;
    }

    return DateTime.parse(value).dateOnly();
  }

  Future<void> delete() {
    return _sharedPreferences.remove('last_interaction_date');
  }

  Future<void> set(DateTime value) {
    final str = value.toIso8601String();

    return _sharedPreferences.setString('last_interaction_date', str);
  }
}
