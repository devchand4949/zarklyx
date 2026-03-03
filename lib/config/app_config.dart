class AppConfig {
  AppConfig._();

  static const String appName = "com.zarklyx.app";
  static const String appVersion = '1.0.0';
  static const String appId = 'com.zarklyx.app';


  static const bool isProduction = bool.fromEnvironment("PRODUCTION",defaultValue: false);
  static const bool isStaging = bool.fromEnvironment("STAGING",defaultValue: false);

  //  base url................................
  static String get apiBaseUrl{
    if(isProduction){
      return 'https://api.zarklyx.com';
    }else if (isStaging){
      return 'https://staging-api.zarklyx.com';
    }
    return 'http://localhost:3000';
  }

  // timeout......................
  static const Duration connectionTimeOut = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

}

/// Environment enum
enum Environment { development, staging, production }

/// Get current environment
Environment getCurrentEnvironment() {
  if (AppConfig.isProduction) {
    return Environment.production;
  } else if (AppConfig.isStaging) {
    return Environment.staging;
  }
  return Environment.development;
}
