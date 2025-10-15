// import 'package:dio/dio.dart';
//
// class DioInterceptor extends Interceptor {
//   final Dio _dio;
//
//   DioInterceptor(this._dio);
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) async {
//     if (err.response?.statusCode == 401) {
//       // جرب تحدث التوكن
//       final refreshed = await _refreshToken();
//       if (refreshed) {
//         final retryRequest = await _retry(err.requestOptions);
//         return handler.resolve(retryRequest);
//       }
//     }
//
//     return handler.next(err);
//   }
//
//   Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
//     final options = Options(
//       method: requestOptions.method,
//       headers: requestOptions.headers,
//     );
//     return _dio.request(
//       requestOptions.path,
//       data: requestOptions.data,
//       queryParameters: requestOptions.queryParameters,
//       options: options,
//     );
//   }
//
//   Future<bool> _refreshToken() async {
//     try {
//       // استبدل باللوجيك الحقيقي للـ refresh
//       final res = await _dio.post('/auth/v1/token', data: {
//         'refresh_token': "your_refresh_token",
//         'grant_type': 'refresh_token',
//       });
//       final newAccessToken = res.data['access_token'];
//       // خزنه عندك
//       _dio.options.headers['Authorization'] = 'Bearer $newAccessToken';
//       return true;
//     } catch (_) {
//       return false;
//     }
//   }
// }
