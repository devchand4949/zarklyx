import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jarkly/core/network/initial_binding/initial_binding.dart';
import 'package:jarkly/routes.dart';
import 'core/theme/app_theme.dart';
import 'package:get/get.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await FlutterDownloader.initialize(
    debug: true,// production me false
    ignoreSsl: true,// production me false
  );

  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      initialBinding: InitialBinding(),
      initialRoute: Routes.splash_screen,
      getPages: AppPages.pages,
    );
  }
}

