import 'package:bloc_demo/bloc/switch%20bloc/switch_bloc.dart';
import 'package:bloc_demo/bloc/theme%20bloc/theme_bloc.dart';
import 'package:bloc_demo/bloc/theme%20bloc/theme_state.dart';
import 'package:bloc_demo/intro_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main(List<String> args) {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            return SwitchBloc();
          },
        ),

        BlocProvider(create: (context) => ThemeBloc()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return MaterialApp(theme: state.theme, home: const IntroPage());
      },
    );
  }
}
