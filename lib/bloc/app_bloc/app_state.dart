part of 'app_bloc.dart';

abstract class AppState extends Equatable {
  const AppState();

  @override
  List<Object?> get props => [];
}

class AppInitial extends AppState {}

class AppUserLoadedState extends AppState {
  final UserModel user;

  const AppUserLoadedState({required this.user});

  @override
  List<Object?> get props => [user];
}

