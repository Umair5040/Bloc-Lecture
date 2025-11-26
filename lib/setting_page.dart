import 'package:bloc_demo/bloc/theme%20bloc/theme_bloc.dart';
import 'package:bloc_demo/bloc/theme%20bloc/theme_event.dart';
import 'package:bloc_demo/bloc/theme%20bloc/theme_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    print('Home build called');
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            BlocBuilder<ThemeBloc, ThemeState>(
              builder: (context, state) {
                return ListTile(
                  leading: Icon(
                    (state.isToggeled) ? Icons.dark_mode : Icons.light_mode,
                  ),

                  title: Text(state.title),

                  trailing: Switch(
                    value: state.isToggeled,

                    onChanged: (value) {
                      print(value);
                      context.read<ThemeBloc>().add(ThemeEvent(value));
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/*

import 'dart:developer';

import 'package:bloc_demo/bloc/Counter%20bloc/counter_bloc.dart';
import 'package:bloc_demo/bloc/switch%20bloc/switch_bloc.dart';
import 'package:bloc_demo/bloc/switch%20bloc/switch_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _HomePageState();
}

class _HomePageState extends State<SettingPage> {
  late CounterBloc counterBloc;

  @override
  void initState() {
    counterBloc = CounterBloc();

    super.initState();
  }

  @override
  void dispose() {
    counterBloc.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('Home build called');
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            BlocBuilder<SwitchBloc, bool>(
              // bloc: switchBloc,
              builder: (context, state) {
                return Switch(
                  value: state,
                  onChanged: (value) {
                    var myValue = context.read<SwitchBloc>().state;
                    log(myValue.toString());
                    context.read<SwitchBloc>().add(
                      SwitchEvent(isToggeled: value),
                    );
                  },
                );
              },
            ),
            // BlocBuilder<CounterBloc, CounterState>(
            //   bloc: counterBloc,
            //   builder: (context, state) {
            //     return Text(state.value.toString());
            //   },
            // ),
            // ElevatedButton(
            //   onPressed: () {
            //     counterBloc.add(IncrementCounterEvent());
            //   },
            //   child: Text('+'),
            // ),
            // ElevatedButton(
            //   onPressed: () {
            //     counterBloc.add(DecrementCounterEvent());
            //   },
            //   child: Text('-'),
            // ),
          ],
        ),
      ),
    );
  }
}

 */
