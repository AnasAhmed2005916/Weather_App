import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_iti/cubit/unit_state.dart';

class UnitCubit extends Cubit<UnitState> {
  UnitCubit() : super(UnitState('c'));
  void toggleState() {
    if (state.degree == 'c') {
      emit(UnitState('f'));
    } else {
      emit(UnitState('c'));
    }
  }
}
