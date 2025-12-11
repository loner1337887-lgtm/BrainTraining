import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/user_model.dart';

part 'app_event.dart';
part 'app_state.dart';

/// Главный BLoC приложения для управления глобальным состоянием
class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc() : super(AppInitial()) {
    on<AppUserLoaded>(_onUserLoaded);
    on<AppUserUpdated>(_onUserUpdated);
    on<AppLogout>(_onLogout);
  }

  void _onUserLoaded(AppUserLoaded event, Emitter<AppState> emit) {
    emit(AppUserLoadedState(user: event.user));
  }

  void _onUserUpdated(AppUserUpdated event, Emitter<AppState> emit) {
    if (state is AppUserLoadedState) {
      final currentState = state as AppUserLoadedState;
      emit(AppUserLoadedState(user: event.user));
    }
  }

  void _onLogout(AppLogout event, Emitter<AppState> emit) {
    emit(AppInitial());
  }
}

