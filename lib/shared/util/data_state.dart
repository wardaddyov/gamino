import 'package:dio/dio.dart';

/// Base abstract class representing a data state
abstract class DataState<T> {
  final T? data;
  final DioException? error;

  const DataState({this.data, this.error});
}

/// Success state class containing data
class DataSuccess<T> extends DataState<T> {
  const DataSuccess(T data) : super(data: data);
}

/// Failure state class containing DioException and optional error message
class DataFailed<T> extends DataState<T> {
  final String? errorMessage; // Optional error message for additional info

  // Constructor accepting DioException and optional error message
  const DataFailed({DioException? error, this.errorMessage})
      : super(error: error);
}
