import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gamino/features/login/data/login_repository.dart';
import 'package:gamino/shared/util/data_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    final loginRepository = LoginRepository();
    // AndroidOptions _getAndroidOptions() => const AndroidOptions(
    //       encryptedSharedPreferences: true,
    //     );
    // final storage =
    //     FlutterSecureStorage(aOptions: _getAndroidOptions()); // Read values
    on<LoginUser>((event, emit) async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      emit(LoggingIn());
      await Future.delayed(Duration(seconds: 2));

      final dataState =
          await loginRepository.loginUser(event.email, event.password);

      if (dataState is DataSuccess) {
        // await storage.write(key: "IS_LOGGED_IN", value: "1");
        await prefs.setBool('IS_LOGGED_IN', true);
        emit(LoginSuccess());
      }
      if (dataState is DataFailed) {
        emit(LoginFailure());
      }
    });

    on<LogOutUser>((event, emit) async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove('IS_LOGGED_IN');
      // await storage.delete(key: "IS_LOGGED_IN");
      emit(LoginInitial());
    });
  }
}
