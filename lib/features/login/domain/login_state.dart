part of 'login_bloc.dart';

sealed class LoginState extends Equatable {
  const LoginState();
}

final class LoginInitial extends LoginState {
  @override
  List<Object> get props => [];
}

final class LoggingIn extends LoginState {
  @override
  List<Object> get props => [];
}

final class LoggingOut extends LoginState {
  @override
  List<Object> get props => [];
}

final class LoginSuccess extends LoginState {
  @override
  List<Object> get props => [];
}

final class LoginFailure extends LoginState {
  @override
  List<Object> get props => [];
}
