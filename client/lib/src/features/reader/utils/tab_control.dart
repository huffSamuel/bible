import 'package:bible/src/common/ioc.dart';
import 'package:bible/src/features/core/data/app_theme.dart';
import 'package:bible/src/features/core/domain/theme_mode.dart';
import 'package:bible/src/features/settings/data/settings_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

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
