import 'package:flutter/material.dart';

class ThemeState {
  final bool isToggeled;
  final ThemeData theme;
  final String title;

  const ThemeState({
    required this.isToggeled,
    required this.theme,
    required this.title,
  });
}
