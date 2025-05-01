import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import '../../reader/presentation/reader_settings.dart';
import '../data/app_theme.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(title: Text('Settings')),
        SliverList.list(
          children: [
            ListTile(
              leading: CircleAvatar(
                child: Icon(Icons.display_settings_outlined),
              ),
              title: Text(
                'Display',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (c) => DisplaySettingsView(),
                ),
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                child: Icon(LineAwesomeIcons.book_solid),
              ),
              title: Text('Reader'),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (c) => ReaderSettingsView(),
                ),
              ),
            )
          ],
        )
      ],
    );
  }
}

class DisplaySettingsView extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(effectiveThemeModeProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Display')),
      body: ListView(
        children: [
          ListTile(
            title: Text('Theme Mode'),
            subtitle: Text(prettifyEnumName(mode.name)),
            onTap: () => showDialog(
              context: context,
              builder: (c) => SelectThemeDialog(current: mode),
            ),
          )
        ],
      ),
    );
  }
}

class SelectThemeDialog extends ConsumerStatefulWidget {
  final ThemeMode current;

  const SelectThemeDialog({super.key, required this.current});

  @override
  ConsumerState<SelectThemeDialog> createState() => _SelectThemeDialogState();
}

class _SelectThemeDialogState extends ConsumerState<SelectThemeDialog> {
  late ThemeMode _current;

  @override
  void initState() {
    _current = widget.current;
    super.initState();
  }

  void _set(ThemeMode? mode) => setState(() => _current = mode!);
  void _close() => Navigator.of(context).pop();
  void _save() {
    ref.read(effectiveThemeModeProvider.notifier).set(_current);
    _close();
  }

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      title: Text('Theme Mode'),
      children: [
        ...[ThemeMode.light, ThemeMode.dark, ThemeMode.system].map(
          (m) => RadioListTile(
            value: m,
            title: Text(prettifyEnumName(m.name)),
            groupValue: _current,
            onChanged: _set,
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: OverflowBar(
            alignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _close,
                child: Text('Cancel'),
              ),
              TextButton(
                onPressed: _save,
                child: Text('Save'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

String prettifyEnumName(String name) {
  return name[0].toUpperCase() + name.substring(1);
}
