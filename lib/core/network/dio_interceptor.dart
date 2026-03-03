
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jarkly/core/storage/app_storage.dart';
import 'package:jarkly/routes.dart';

class DioInterceptor extends Interceptor {
  final AppStorage tokenService;

  DioInterceptor(this.tokenService);

  @override
  void onRequest(options, handler) async {
    final token = await tokenService.secureStorageRead('${SecureStorageKey.fcmToken}');
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }


  @override
  void onError(DioException err, handler) async {
    if (err.response?.statusCode == 401) {
      await tokenService.secureStorageClear();
      Get.offAllNamed(Routes.signIn);
    }
    super.onError(err, handler);
  }
}
