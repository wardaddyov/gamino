part of 'login_bloc.dart';

sealed class LoginEvent extends Equatable {
  const LoginEvent();
}

final class LoginUser extends LoginEvent {
  final String email;
  final String password;

  LoginUser({required this.email, required this.password});
  @override
  List<Object> get props => [email, password];
}

final class LogOutUser extends LoginEvent {
  @override
  List<Object> get props => [];
}
