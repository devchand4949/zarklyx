import 'package:jarkly/features/attendance/view/attendance_page.dart';
import 'package:jarkly/features/authentication/binding/forgot_pass_binding.dart';
import 'package:jarkly/features/authentication/binding/sign_in_mobile_binding.dart';
import 'package:jarkly/features/authentication/binding/sign_in_screen_binding.dart';
import 'package:jarkly/features/clients/view/client_page.dart';
import 'package:jarkly/features/employee/view/employee_page.dart';
import 'package:jarkly/features/home/binding/home_binding.dart';
import 'package:jarkly/features/home/view/dashboard_page.dart';
import 'package:jarkly/features/profile/binding/manage_profile_binding.dart';
import 'package:jarkly/features/profile/binding/profile_binding.dart';
import 'package:jarkly/features/profile/view/manage_profile.dart';
import 'package:jarkly/features/splash/splash_screen.dart';
import 'package:jarkly/features/token/binding/new_token_binding.dart';
import 'package:jarkly/features/token/binding/show_token_binding.dart';
import 'package:jarkly/features/token/binding/token_binding.dart';
import 'package:jarkly/features/token/view/filter_page.dart';
import 'package:jarkly/features/token/view/new_token.dart';
import 'package:jarkly/features/token/view/search_token.dart';
import 'package:jarkly/features/token/view/show_token.dart';
import 'package:jarkly/features/token/view/sort_page.dart';
import 'package:jarkly/features/token/view/token_page.dart';
import 'features/authentication/binding/otp_binding.dart';
import 'features/authentication/view/forgot_pass_Screen.dart';
import 'features/authentication/view/otp_screen.dart';
import 'features/authentication/view/sign_in_screen.dart';
import 'features/authentication/view/signin_mobile.dart';
import 'features/home/view/home_screen.dart';
import 'features/profile/view/privercy_policy.dart';
import 'features/profile/view/profile_screen.dart';
import 'features/profile/view/term_condition.dart';
import 'package:get/get.dart';


abstract class Routes {
  static const  splash_screen = '/splash_screen';

  static const  signIn = '/signIn_screen';
  static const  signInMobile = '/signInMobile_screen';
  static const  otp = '/otp_screen';
  static const  forgot_pass_screen = '/forgot_pass_screen';

  static const  dashboard_screen = '/dashboard_screen';

  static const  bottom_appBar_screen = '/bottom_appBar_screen';
  static const  profileScreen = '/profile_screen';
  static const  termConditionScreen = '/term_condition_screen';
  static const  privacyPolicyScreen = '/privercy_policy_screen';

  static const  homeScreen = '/home_screen';
  static const  manage_profile = '/manage_profile';

  static const  client_screen = '/client_screen';
  static const  employee_screen = '/employee_screen';
  static const  attendance_screen = '/attendance_screen';
  static const  influencer_screen = '/influencer_screen';
  static const  cloud_screen = '/cloud_screen';
  static const  smm_screen = '/smm_screen';
  static const  project_screen = '/project_screen';

  static const  token_screen = '/token_screen';
  static const  token_filter_screen = '/token_filter_screen';
  static const  token_sort_screen = '/token_sort_screen';
  static const  token_newToken_screen = '/token_newToken_screen';
  static const  token_showToken_screen = '/token_showToken_screen';
  static const  token_searchToken_screen = '/token_searchToken_screen';
}


class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: Routes.dashboard_screen,
      page: () => DashboardPage(),
    ),

    GetPage(
        name: Routes.splash_screen,
        page: () => SplashScreen(),
    ),
    /// auth routes....................
    GetPage(
      name: Routes.signIn,
      page: () => const SignInScreen(),
      binding: SignInScreenBinding()
    ),
    GetPage(
      name: Routes.signInMobile,
      page: () => const SignInMobileScreen(),
      binding: SignInMobileBinding()
    ),
    GetPage(
      name: Routes.otp,
      page: () => OtpScreen(),
      binding: OtpBinding(), //  controller lifecycle handled here
    ),
    GetPage(
      name: Routes.forgot_pass_screen,
      page: () => const ForgotPassScreen(),
      binding: ForgotPassBinding()
    ),


    GetPage(
      name: Routes.profileScreen,
      page: () => const ProfileScreen(),
      binding: ProfileBinding()
    ),
    GetPage(
      name: Routes.termConditionScreen,
      page: () => const TermCondition(),
    ),
    GetPage(
      name: Routes.privacyPolicyScreen,
      page: () => const PrivacyPolicy(),
    ),
    GetPage(
      name: Routes.homeScreen,
      page: () => HomeScreen(),
      binding: HomeBinding()
    ),
    /// navigation routes................................
    GetPage(
      name: Routes.manage_profile,
      page: () => ManageProfile(),
      binding: ManageProfileBinding()
    ),
    GetPage(
      name: Routes.client_screen,
      page: () => ClientPage(),
    ),
    GetPage(
      name: Routes.employee_screen,
      page: () => EmployeePage(),
    ),
    // token ...............................
    GetPage(
      name: Routes.token_screen,
      page: () => TokenPage(),
      binding: TokenBinding()
    ),
    GetPage(
      name: Routes.token_filter_screen,
      page: () => TokenFilterPage(),
      binding: TokenBinding()
    ),
    GetPage(
        name: Routes.token_sort_screen,
        page: () => TokenSortPage(),
    ),
    GetPage(
        name: Routes.token_newToken_screen,
        page: () => NewToken(),
      binding: NewTokenBinding()
    ),
    GetPage(
        name: Routes.token_showToken_screen,
        page: () => ShowToken(),
        binding: ShowTokenBinding()
    ),
    GetPage(
        name: Routes.token_searchToken_screen,
        page: () => SearchToken(),
    ),

    GetPage(
      name: Routes.smm_screen,
      page: () => AttendancePage(),
    ),
    GetPage(
      name: Routes.cloud_screen,
      page: () => AttendancePage(),
    ),
    GetPage(
      name: Routes.influencer_screen,
      page: () => AttendancePage(),
    ),
    GetPage(
      name: Routes.project_screen,
      page: () => AttendancePage(),
    ),
  ];
}
