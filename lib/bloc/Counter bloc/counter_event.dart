sealed class CounterEvent {
  const CounterEvent();
}

class IncrementCounterEvent extends CounterEvent {}

class DecrementCounterEvent extends CounterEvent {}
