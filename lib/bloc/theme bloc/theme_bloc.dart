import 'dart:developer';

import 'package:bloc_demo/bloc/theme%20bloc/theme_event.dart';
import 'package:bloc_demo/bloc/theme%20bloc/theme_state.dart';
import 'package:bloc_demo/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc()
    : super(
        ThemeState(isToggeled: false, theme: lightTheme, title: 'Dark mode'),
      ) {
    on<ThemeEvent>(themeEvent);
  }

  void themeEvent(ThemeEvent event, Emitter<ThemeState> emit) {
    log(event.toggled.toString());
    if (!event.toggled) {
      emit(
        ThemeState(isToggeled: false, theme: lightTheme, title: 'Dark mode'),
      );
    } else {
      emit(ThemeState(isToggeled: true, theme: darkTheme, title: 'Light mode'));
    }
  }
}
