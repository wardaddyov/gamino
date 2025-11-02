import 'package:dio/dio.dart';
import 'package:gamino/shared/util/data_state.dart';

class LoginRepository {
  final Dio dio;

  LoginRepository()
      : dio = Dio(
          BaseOptions(
            baseUrl: 'https://reqres.in/api',
            connectTimeout: Duration(seconds: 15),
            receiveTimeout: Duration(seconds: 15),
          ),
        );

  Future<DataState> loginUser(String email, String password) async {
    try {
      Response response = await dio.post(
        '/login', // Endpoint
        options: Options(
          headers: {
            'accept': '*/*', // Accept all content types
          },
        ),
        data: {'email': email, 'password': password},
      );
      // Return response if successful
      return DataSuccess(response.data);
    } on DioException catch (e) {
      print(e.response.toString());
      // Handle errors
      // print('Error: ${e.response?.statusCode} - ${e.response?.data}');
      // print(e);
      return DataFailed(error: e);
    }
  }
}
