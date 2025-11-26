import 'package:bloc_demo/bloc/Counter%20bloc/counter_event.dart';
import 'package:bloc_demo/bloc/Counter%20bloc/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(value: 0)) {
    on<IncrementCounterEvent>((event, emit) {
      emit(CounterState(value: state.value + 1));
    });

    on<DecrementCounterEvent>((event, emit) {
      emit(CounterState(value: state.value - 1));
    });
  }
}
