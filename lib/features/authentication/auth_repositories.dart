import 'package:jarkly/features/authentication/model/sign_in_model.dart';

abstract class AuthRepository {
  Future<SignInResponseModel> login({required SignInModel signModel});
  Future<SignInOtpResponseModel> sendLogInOtp({required SignInModel signModel});
  Future<SignInOtpResponseModel> verifiedLogInOtp({required SignInModel signModel});
  Future<SignInResponseModel> googleLogin({required SignInModel signModel});
}



