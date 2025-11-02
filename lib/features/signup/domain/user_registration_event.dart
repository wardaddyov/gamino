part of 'user_registration_bloc.dart';

sealed class UserRegistrationEvent extends Equatable {
  const UserRegistrationEvent();
}

final class RegisterUser extends UserRegistrationEvent {
  final String email;
  final String password;

  RegisterUser({required this.email, required this.password});
  @override
  List<Object> get props => [email, password];
}
