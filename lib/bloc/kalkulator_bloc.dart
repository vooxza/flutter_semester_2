import 'package:flutter_bloc/flutter_bloc.dart';

import '../events/kalkulator_event.dart';
import '../states/kalkulator_state.dart';

class KalkulatorBloc extends Bloc<KalkulatorEvent, KalkulatorState> {
  KalkulatorBloc() : super(KalkulatorState.initial()) {
    on<HitungEvent>((event, emit) {
      double result = 0;

      switch (event.operator) {
        case '+':
          result = event.a + event.b;
          break;
        case '-':
          result = event.a - event.b;
          break;
        case 'x':
          result = event.a * event.b;
          break;
        case ':':
          result = event.b != 0 ? event.a / event.b : 0;
          break;
      }

      emit(KalkulatorState(hasil: result));
    });

    on<ResetEvent>((event, emit) {
      emit(KalkulatorState.initial());
    });
  }
}
