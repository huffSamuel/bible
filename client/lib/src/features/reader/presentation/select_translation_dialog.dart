import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/bible_repository.dart';
import '../data/providers/current_bible.dart';
import '../../core/data/bible.dart';

const _allowDownloadTranslations = false;

Future<void> showSelectTranslationDialog(BuildContext context) => showDialog(
      context: context,
      builder: (_) => _SelectTranslationDialog(),
    );

class _SelectTranslationDialog extends ConsumerWidget {
  final _localBibleRepository = LocalBibleRepository();

  final downloadable = [];

  void _setTranslation(BuildContext context, WidgetRef ref, Bible translation) {
    final currentBible = ref.read(currentBibleProvider.notifier);

    currentBible.set(translation);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentBible = ref.watch(currentBibleProvider);

    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
        icon: Icon(Icons.close),
        onPressed: () => Navigator.of(context).pop(),
      )),
      body: Container(
        color: Theme.of(context).colorScheme.surface,
        child: ListView(
          children: [
            ..._localBibleRepository.getAll().map((x) => _TranslationListTile(
                  translation: x,
                  onTap: () => _setTranslation(context, ref, x),
                  selected: currentBible == x,
                )),
            if (_allowDownloadTranslations)
              ...downloadable.map(
                (x) => _DownloadTranslationListTile(
                    translation: x,
                    onDownload: () {
                      final completer = Completer();
        
                      Future.delayed(Duration(seconds: 2))
                          .then((_) => completer.complete());
        
                      return completer;
                    }),
              )
          ].toList(),
        ),
      ),
    );
  }
}

class _DownloadTranslationListTile extends StatefulWidget {
  final Bible translation;
  final Completer Function() onDownload;

  const _DownloadTranslationListTile({
    required this.translation,
    required this.onDownload,
  });

  @override
  State<_DownloadTranslationListTile> createState() =>
      _DownloadTranslationListTileState();
}

enum DownloadState { initial, downloading, downloaded }

class _DownloadTranslationListTileState
    extends State<_DownloadTranslationListTile> {
  var _state = DownloadState.initial;

  Widget get _icon {
    switch (_state) {
      case DownloadState.initial:
        return Icon(Icons.download, key: ValueKey(_state));
      case DownloadState.downloading:
        return Icon(Icons.downloading, key: ValueKey(_state));
      default:
        return Icon(
          Icons.download_done,
          color: Colors.green[800],
          key: ValueKey(_state),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.translation.title),
      trailing: Stack(alignment: Alignment.center, children: [
        AnimatedSwitcher(
          duration: Duration(milliseconds: 200),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: _icon,
        ),
        CircularProgressIndicator(
          value: _state == DownloadState.downloading ? null : 0,
        ),
      ]),
      onTap: () {
        var completer = widget.onDownload();

        setState(() {
          _state = DownloadState.downloading;
        });

        completer.future.then((_) => setState(() {
              _state = DownloadState.downloaded;
            }));
      },
    );
  }
}

class _TranslationListTile extends StatelessWidget {
  final Bible translation;
  final VoidCallback onTap;
  final bool selected;

  const _TranslationListTile({
    required this.translation,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(translation.title),
      onTap: onTap,
      selected: selected,
      trailing: selected ? Icon(Icons.check) : null,
    );
  }
}
