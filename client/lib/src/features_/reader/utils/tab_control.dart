import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../common/ioc.dart';
import '../../core/data/app_theme.dart';
import '../../core/domain/theme_mode.dart';
import '../../settings/data/settings_service.dart';

void activateReader(BuildContext context, WidgetRef ref) {
  final settingService = ioc<SettingsService>();

  ref.read(effectiveAppThemeModeProvider.notifier).set(AppThemeMode.reader);

  if(settingService.isEnabled(Settings.readerWakelock)) {
    print('enabling wakelock');
    WakelockPlus.enable();
  }
  // If screen lock is enabled, wakelock
}

void deactivateReader(BuildContext context, WidgetRef ref) {
  ref.read(effectiveAppThemeModeProvider.notifier).set(AppThemeMode.app);

  WakelockPlus.disable();
}
