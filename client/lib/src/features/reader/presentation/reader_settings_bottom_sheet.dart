import 'package:bible/src/features/reader/data/reader_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../wip/theme/domain/reader_color_scheme.dart';

void showReaderSettingsBottomSheet(BuildContext context) =>
    showModalBottomSheet(
      context: context,
      builder: (_) => ReaderSettingsBottomSheet(),
    );

class ReaderSettingsBottomSheet extends ConsumerWidget {
  void _scaleUp(WidgetRef ref) {
    ref.read(readerScaleProvider.notifier).scaleUp();
  }

  void _scaleDown(WidgetRef ref) {
    ref.read(readerScaleProvider.notifier).scaleDown();
  }

  void _openFontTab() {}

  void _openAllSettings(BuildContext context) {
    Navigator.of(context).pop();
    // Navigate to settings tab
  }

  void _selectReaderColorScheme(ReaderColorScheme scheme) {}

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canScaleUp = ref.watch(canScaleUpProvider);
    final canScaleDown = ref.watch(canScaleDownProvider);

    return BottomSheet(
      onClosing: () {},
      builder: (_) {
        return Column(
          children: [
            const SizedBox(height: 12.0),
            ListTile(
              title: Text('Font'),
              subtitle: Text('Default'),
              trailing: Icon(Icons.chevron_right_rounded),
              onTap: _openFontTab,
            ),
            const SizedBox(height: 8),
            _FontScaleControl(
              scaleUp: canScaleUp ? () => _scaleUp(ref): null,
              scaleDown: canScaleDown ? () => _scaleDown(ref) : null,
            ),
            const SizedBox(height: 8),
            _ReaderColorSchemeControl(
              schemeSelected: _selectReaderColorScheme,
              options: [
                _ReaderColorSchemeOption(
                  readerColorScheme: ReaderColorScheme(
                    id: 1,
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: Colors.red,
                    ),
                  ),
                  selected: false,
                ),
                _ReaderColorSchemeOption(
                  readerColorScheme: ReaderColorScheme(
                    id: 2,
                    colorScheme:
                        ColorScheme.fromSwatch(primarySwatch: Colors.blue),
                  ),
                  selected: false,
                ),
              ],
            ),
            const Spacer(),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: FilledButton.tonalIcon(
                  onPressed: () => _openAllSettings(context),
                  icon: Icon(Icons.chevron_right),
                  iconAlignment: IconAlignment.end,
                  label: Text('More Setttings'),
                ),
              ),
            ),
            const SizedBox(height: 12.0),
          ],
        );
      },
    );
  }
}

class _FontScaleControl extends StatelessWidget {
  final VoidCallback? scaleUp;
  final VoidCallback? scaleDown;

  const _FontScaleControl({
    super.key,
    required this.scaleUp,
    required this.scaleDown,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Row(
        children: [
          Expanded(
            child: FilledButton.tonal(
              style: FilledButton.styleFrom(
                shape: _firstButtonShape,
              ),
              child: const Icon(Icons.text_decrease),
              onPressed: scaleDown,
            ),
          ),
          const SizedBox(width: 2),
          Expanded(
            child: FilledButton.tonal(
              style: FilledButton.styleFrom(
                padding: EdgeInsets.zero,
                shape: _endButtonShape,
              ),
              onPressed: scaleUp,
              child: const Icon(Icons.text_increase),
            ),
          ),
        ],
      ),
    );
  }
}

OutlinedBorder get _firstButtonShape => const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomLeft: Radius.circular(12),
      ),
    );

OutlinedBorder get _endButtonShape => const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(12),
        bottomRight: Radius.circular(12),
      ),
    );

class _ReaderColorSchemeControl extends StatelessWidget {
  final void Function(ReaderColorScheme) schemeSelected;
  final List<_ReaderColorSchemeOption> options;

  const _ReaderColorSchemeControl({
    super.key,
    required this.schemeSelected,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: options,
      ),
    );
  }
}

class _ReaderColorSchemeOption extends ConsumerWidget {
  final ReaderColorScheme readerColorScheme;
  final bool selected;

  const _ReaderColorSchemeOption({
    super.key,
    required this.readerColorScheme,
    required this.selected,
  });

  double get _borderWidth => selected ? 3 : 1;

  Color _borderColor(ThemeData themeData) {
    if (!selected) {
      return themeData.colorScheme.onSurface;
    }

    return themeData.colorScheme.primary;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 150),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4.0),
              color: colorScheme.surface,
              border: Border.all(
                width: _borderWidth,
                color: _borderColor(Theme.of(context)),
              ),
            ),
            height: 48,
            width: 48,
            child: Center(
              child: Text(
                'Aa',
                style: TextStyle(
                  color: colorScheme.brightness == Brightness.light
                      ? Colors.black
                      : Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
