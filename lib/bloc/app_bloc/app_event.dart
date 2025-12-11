part of 'app_bloc.dart';

abstract class AppEvent extends Equatable {
  const AppEvent();

  @override
  List<Object?> get props => [];
}

class AppUserLoaded extends AppEvent {
  final UserModel user;

  const AppUserLoaded(this.user);

  @override
  List<Object?> get props => [user];
}

class AppUserUpdated extends AppEvent {
  final UserModel user;

  const AppUserUpdated(this.user);

  @override
  List<Object?> get props => [user];
}

class AppLogout extends AppEvent {}

