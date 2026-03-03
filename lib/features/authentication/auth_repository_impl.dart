import 'package:dio/dio.dart';
import 'package:jarkly/config/api_endpoints.dart';
import 'package:jarkly/core/network/dio_client.dart';
import 'package:jarkly/features/authentication/model/sign_in_model.dart';
import '../../core/errors/exception.dart';
import 'auth_repositories.dart';

class AuthRepositoryImpl implements AuthRepository {
  final DioClient apiService;

  AuthRepositoryImpl(this.apiService);

  /// login api.............................................
  @override
  Future<SignInResponseModel> login({required SignInModel signModel}) async {
    try {
      final response = await apiService.dio.post(
        ApiEndPoint.login,
        data: signModel.toJson(),
      );

      final data = SignInResponseModel.fromJson(response.data);

      //  Backend-level failure (password wrong)
      if (!data.success) {
        throw AuthException(message: data.message);
      }

      return data;
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('ERROR: ${e.message}');
      if (e.response != null && e.response?.data != null) {
        final msg = e.response?.data['message'];

        //  Login / auth failure AuthException
        throw AuthException(message: msg ?? 'Authentication failed');
      }

      throw NoInternetException();
    }
  }

  /// sign in with google api.................................
  @override
  Future<SignInResponseModel> googleLogin({required SignInModel signModel,}) async {
    try {
      final response = await apiService.dio.post(
        ApiEndPoint.login,
        data: signModel.toJson(),
      );

      final data = SignInResponseModel.fromJson(response.data);

      //  Backend-level failure (password wrong)
      if (!data.success) {
        throw AuthException(message: data.message);
      }

      return data;
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final msg = e.response?.data['message'];

        //  Login / auth failure AuthException
        throw AuthException(message: msg ?? 'Authentication failed');
      }

      throw NoInternetException();
    }
  }

  /// send otp api............................................
  @override
  Future<SignInOtpResponseModel> sendLogInOtp({required SignInModel signModel,}) async {
    try {
      final response = await apiService.dio.post(
        ApiEndPoint.sendOtp,
        data: signModel.toJson(),
      );

      final data = SignInOtpResponseModel.fromJson(response.data);

      if (!data.success) {
        throw AuthException(message: data.message);
      }

      return data;
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final msg = e.response?.data['message'];

        //  Login / auth failure AuthException
        throw AuthException(message: msg ?? 'Authentication failed');
      }

      throw NoInternetException();
    }
  }

  /// verified otp api........................................
  @override
  Future<SignInOtpResponseModel> verifiedLogInOtp({required SignInModel signModel,}) async {
    try {
      final response = await apiService.dio.post(
        ApiEndPoint.verifyOtp,
        data: signModel.toJson(),
      );

      final data = SignInOtpResponseModel.fromJson(response.data);

      if (!data.success) {
        throw AuthException(message: data.message);
      }

      return data;
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final msg = e.response?.data['message'];

        //  Login / auth failure AuthException
        throw AuthException(message: msg ?? 'Authentication failed');
      }

      throw NoInternetException();
    }
  }
}
