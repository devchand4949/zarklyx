import 'package:dio/dio.dart';
import 'package:jarkly/config/api_endpoints.dart';
import 'package:jarkly/config/app_config.dart';
import 'package:jarkly/core/network/dio_interceptor.dart';
import 'package:jarkly/core/storage/app_storage.dart';

class DioClient {
  late Dio dio;
  DioClient(AppStorage tokenServices){
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndPoint.baseUrl,
        connectTimeout: AppConfig.receiveTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        sendTimeout: AppConfig.sendTimeout,
        headers: {'Content-Type': 'application/json'},
      ),
    );
    dio.interceptors.add(DioInterceptor(tokenServices),);
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print("------------ REQUEST ------------");
          print("URL: ${options.uri}");
          print("METHOD: ${options.method}");
          print("HEADERS: ${options.headers}");
          print("BODY: ${options.data}");
          print("---------------------------------");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          print("------------ RESPONSE ------------");
          print("STATUS: ${response.statusCode}");
          print("DATA: ${response.data}");
          print("----------------------------------");
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          print("------------ ERROR ------------");
          print("URL: ${e.requestOptions.uri}");
          print("STATUS: ${e.response?.statusCode}");
          print("MESSAGE: ${e.message}");
          print("--------------------------------");
          return handler.next(e);
        },
      ),
    );
  }
}
