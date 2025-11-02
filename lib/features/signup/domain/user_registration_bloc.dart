import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gamino/features/signup/data/signup_repository.dart';
import 'package:gamino/shared/util/data_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'user_registration_event.dart';
part 'user_registration_state.dart';

class UserRegistrationBloc
    extends Bloc<UserRegistrationEvent, UserRegistrationState> {
  UserRegistrationBloc() : super(UserRegistrationInitial()) {
    final signupRepository = SignupRepository();
    // AndroidOptions _getAndroidOptions() => const AndroidOptions(
    //       encryptedSharedPreferences: true,
    //     );
    // final storage =
    //     FlutterSecureStorage(aOptions: _getAndroidOptions()); // Read values

    on<RegisterUser>((event, emit) async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      emit(RegisteringUser());
      await Future.delayed(Duration(seconds: 2));

      var dataState =
          await signupRepository.registerUser(event.email, event.password);

      if (dataState is DataSuccess) {
        // await storage.write(key: "IS_LOGGED_IN", value: "1");
        await prefs.setBool('IS_LOGGED_IN', true);
        // await storage.write(key: "HAS_SIGNED_UP", value: '1');
        await prefs.setBool('HAS_SIGNED_UP', true);
        emit(UserRegistered());
      }
      if (dataState is DataFailed) {
        emit(RegistrationFailed());
      }
    });
  }
}
