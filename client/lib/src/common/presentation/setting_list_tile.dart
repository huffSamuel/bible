import 'package:bible/src/common/common/callback.dart';
import 'package:flutter/material.dart';

enum SettingListTilePosition {
  first,
  last,
  middle,
  standalone,
}

enum SwitchSettingListTileVariant {
  standard,
  highlighted,
}

class SwitchSettingListTile extends StatelessWidget {
  final Widget title;
  final bool value;
  final Callback<bool> onChanged;
  final SettingListTilePosition position;
  final SwitchSettingListTileVariant variant;

  const SwitchSettingListTile({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.position = SettingListTilePosition.standalone,
  }) : variant = SwitchSettingListTileVariant.standard;

  const SwitchSettingListTile.highlighted({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.position = SettingListTilePosition.standalone,
  }) : variant = SwitchSettingListTileVariant.highlighted;

  BorderRadius get _borderRadius {
    return switch (position) {
      SettingListTilePosition.first => BorderRadius.only(
          topRight: Radius.circular(24),
          topLeft: Radius.circular(24),
          bottomLeft: Radius.zero,
          bottomRight: Radius.zero,
        ),
      SettingListTilePosition.last => BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
          topLeft: Radius.zero,
          topRight: Radius.zero,
        ),
      SettingListTilePosition.standalone =>
        BorderRadius.all(Radius.circular(24.0)),
      _ => BorderRadius.zero,
    };
  }

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: _borderRadius,
    );

    final backgroundColor = switch (variant) {
      SwitchSettingListTileVariant.highlighted =>
        Theme.of(context).colorScheme.primaryContainer,
      _ => null,
    };



    return SwitchListTile(
      title: title,
      value: value,
      onChanged: onChanged,
      shape: shape,
      contentPadding: const EdgeInsets.all(12.0),
      tileColor: backgroundColor,
    );
  }
}
