import 'package:flutter/material.dart';

import '../../../theme/colors.dart';

class ReaderThemes {
  static final all = [
    lightScheme,
    create(
      seedColor: const Color.fromARGB(255, 49, 1, 6),
    ),
    create(
      seedColor: const Color(0xfff5edd6),
    ),
    darkScheme,
    create(
      seedColor: const Color.fromARGB(255, 9, 9, 13),
      brightness: Brightness.dark,
      variant: DynamicSchemeVariant.fruitSalad
    ),
  ];
}
