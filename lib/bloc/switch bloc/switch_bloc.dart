import 'package:bloc_demo/bloc/switch%20bloc/switch_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchBloc extends Bloc<SwitchEvent, bool> {
  SwitchBloc() : super(false) {
    on<SwitchEvent>(switchEvent);
  }

  void switchEvent(SwitchEvent event, Emitter<bool> emit) {
    emit(event.isToggeled);
  }
}
