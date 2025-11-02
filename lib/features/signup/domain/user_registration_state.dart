part of 'user_registration_bloc.dart';

sealed class UserRegistrationState extends Equatable {
  const UserRegistrationState();
}

final class UserRegistrationInitial extends UserRegistrationState {
  @override
  List<Object> get props => [];
}

final class RegisteringUser extends UserRegistrationState {
  @override
  List<Object> get props => [];
}

final class UserRegistered extends UserRegistrationState {
  @override
  List<Object> get props => [];
}

final class RegistrationFailed extends UserRegistrationState {
  @override
  List<Object> get props => [];
}
