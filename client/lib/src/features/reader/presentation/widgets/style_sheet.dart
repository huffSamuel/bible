import 'package:flutter/material.dart'
    show
        WidgetState,
        TextScaler,
        TextStyle,
        Color,
        TextAlign,
        EdgeInsets,
        FontWeight,
        Colors,
        FontFeature,
        TextDecoration;
import 'package:usfm_flutter/usfm_flutter.dart';

StyleSheet styleSheet(bool wordsInRed, double textScale) => StyleSheet(
  wj: MarkerStyle(
    style: TextStyle(
      color: wordsInRed ? Color.fromARGB(255, 210, 56, 45) : null,
    ),
  ),
  h: MarkerStyle(
    textAlign: TextAlign.center,
    padding: EdgeInsets.only(top: 24.0),
    style: TextStyle(
      fontWeight: FontWeight.w900,
      color: Colors.grey[500],
      height: .5,
    ),
  ),
  v: MarkerStyle(
    style: TextStyle(
      fontWeight: FontWeight.w300,
      color: Colors.grey[500],
      fontFeatures: [FontFeature.superscripts()],
    ),
  ),
  textScaler: TextScaler.linear(textScale),
  selectionStyle: {
    WidgetState.selected: const TextStyle(decoration: TextDecoration.underline),
  },
);
