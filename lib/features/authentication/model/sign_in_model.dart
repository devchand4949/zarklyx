
class SignInModel {
  final String? email;
  final String? contact;
  final String? password;
  final String? otp;
  final String? userId;
  final String? googleId;
  final String? firstName;
  final String? lastName;
  final String? picture;
  final bool? emailVerified;
  final String? credential;
  SignInModel({
    this.contact,
    this.password,
    this.otp,
    this.userId,
    this.email,
    this.googleId,
    this.firstName,
    this.lastName,
    this.picture,
    this.emailVerified,
    this.credential
  });

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "contact": contact,
      "password": password,
      "otp": otp,
      "userId" : userId,
      "googleId": googleId,
      "firstName": firstName,
      "lastName": lastName,
      "picture": picture,
      "emailVerified": emailVerified,
      "credential" : credential
    };
  }

  factory SignInModel.fromJson(Map<String, dynamic> json) {
    return SignInModel(
      email: json['email'],
      contact: json['contact'],
      password: json['password'],
      otp: json['otp'],
      userId: json['userId'],
      googleId: json['googleId'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      picture: json['picture'],
      emailVerified: json['emailVerified'],
      credential: json['credential']
    );
  }
}

class SignInResponseModel {
  final bool success;
  final String message;
  final String? token;
  final String? userId;
  final String? companyId;

  SignInResponseModel({
    required this.success,
    required this.message,
    this.token,
    this.userId,
    this.companyId,
  });

  factory SignInResponseModel.fromJson(Map<String, dynamic> json) {
    return SignInResponseModel(
      success: json['success'] == true,
      message: json['message'] ?? '',
      token: json['token'],
      userId: json['userId'],
      companyId : json['companyId']
    );
  }
}

class SignInOtpResponseModel {
  final bool success;
  final String message;
  final String? token;
  final String? userId;
  final String? companyId;

  SignInOtpResponseModel({
    required this.success,
    required this.message,
    this.token,
    this.userId,
    this.companyId,
  });

  factory SignInOtpResponseModel.fromJson(Map<String, dynamic> json) {

    return SignInOtpResponseModel(
        success: json['success'] == true,
        message: json['message'] ?? '',
        token: json['data']['token'],
        userId: json['data']['userId'],
        companyId: json['data']['companyId']
    );
  }
}
