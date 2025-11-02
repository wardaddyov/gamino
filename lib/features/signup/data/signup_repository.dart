import 'package:dio/dio.dart';
import 'package:gamino/shared/util/data_state.dart';

class SignupRepository {
  final Dio dio;

  SignupRepository()
      : dio = Dio(
          BaseOptions(
            baseUrl: 'https://reqres.in/api',
            connectTimeout: Duration(seconds: 15),
            receiveTimeout: Duration(seconds: 15),
          ),
        );

  Future<DataState> registerUser(String email, String password) async {
    try {
      // Perform GET request with Bearer token
      Response response = await dio.post(
        '/register', // Endpoint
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
