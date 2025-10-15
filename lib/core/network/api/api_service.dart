// import 'package:dio/dio.dart';
// import 'package:askor/core/errors/failure.dart';
// import 'package:askor/core/network/interceptor_handler.dart';
//
//
// class ApiService {
//   final Dio _dio;
//
//   ApiService._internal(this._dio);
//
//   static final Dio _dioInstance = Dio()
//     ..interceptors.add(DioInterceptor(_dioInstance));
//
//   static final ApiService instance = ApiService._internal(_dioInstance);
//
//   Future<Response> getRequest(String url, {Map<String, dynamic>? query}) async {
//     try {
//       final response = await _dio.get(url, queryParameters: query);
//       return response;
//     } on DioException catch (e) {
//       final appException = handleDioError(e);
//       return Future.error(appException.message);
//     }
//   }
//
//   Future<Response> postRequest(String url, Map<String, dynamic> data) async {
//     try {
//       final response = await _dio.post(url, data: data);
//       return response;
//     } on DioException catch (e) {
//       final appException = handleDioError(e);
//       return Future.error(appException.message);
//     }
//   }
//
//   Future<Response> putRequest(String url, Map<String, dynamic> data) async {
//     try {
//       final response = await _dio.put(url, data: data);
//       return response;
//     } on DioException catch (e) {
//       final appException = handleDioError(e);
//       return Future.error(appException.message);
//     }
//   }
//
//   Future<Response> deleteRequest(String url, {Map<String, dynamic>? data}) async {
//     try {
//       final response = await _dio.delete(url, data: data);
//       return response;
//     } on DioException catch (e) {
//       final appException = handleDioError(e);
//       return Future.error(appException.message);
//     }
//   }
// }
//
