// ignore_for_file: prefer_const_constructors, constant_identifier_names

import 'package:event_management/middelware/my_middelware.dart';
import 'package:event_management/view/PROFILE/Main_Profile.dart';
import 'package:event_management/view/RESERVATION/CartScreen.dart';
import 'package:event_management/view/RESERVATION/ListFoodDrndAccessScreen.dart';
import 'package:event_management/view/RESERVATION/ReservationLocationScreen.dart';
import 'package:event_management/view/auth/forgotpassword/forgotpassword_screen.dart';
import 'package:event_management/view/auth/forgotpassword/newPassword_screen.dart';
import 'package:event_management/view/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:event_management/view/auth/login.dart';
import 'package:event_management/view/auth/register.dart';
import 'package:event_management/view/auth/sucsess_registration.dart';
import 'package:event_management/view/auth/sucsses_rest_password.dart';
import 'package:event_management/view/auth/verifyregister.dart';
import 'package:event_management/view/home/CARTS/CartHomeInfoScreen.dart';
import 'package:event_management/view/home/CARTS/LocationCartHomeScreen.dart';
import 'package:event_management/view/home/HostScreen.dart';
import 'package:event_management/view/home/InfoOfLocationScreen.dart';
import 'package:event_management/view/home/CARTS/MyCartForHomeScreen.dart';
import 'package:event_management/view/home/home.dart';
import 'package:event_management/view/logo_screen.dart';
import 'package:event_management/view/navBarScreen.dart';
import 'package:event_management/view/navbarIcon/RESERV/AddToSupplementScreen.dart';
import 'package:event_management/view/navbarIcon/RESERV/CategoryScreen.dart';
import 'package:event_management/view/navbarIcon/RESERV/DetailsOfReservationScreen.dart';
import 'package:event_management/view/onbarding/onboarding.dart';
import 'package:event_management/view/onbarding/onboarding_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(name: '/LogoScreen', page: () => LogoScreen()),

  ///////////////////////forgot password///////////////////////////
  GetPage(name: AppRoutes.forgetPassword, page: () => ForgotPasswordScreen()),
  GetPage(name: AppRoutes.verfiyCodeResetPassword,page: () => VerifyYourEmailScreen()),
  GetPage(name: AppRoutes.NewPasswordScreenScreen,page: () => NewPasswordScreenScreen()),
  GetPage(name: "/", page: () => const Onboarding(), middlewares: [MyMiddelware()]),
  GetPage(name: AppRoutes.onboardingScreen, page: () => const OnBoardingScreen()),
  GetPage(name: AppRoutes.logo, page: () => const LogoScreen()),
  /////////////////////////////aouth///////////////////////////////////////////////////////////////////////////
  GetPage(name: AppRoutes.register, page: () => const Register()),
  GetPage(name: AppRoutes.verifyRegister, page: () => VerifyRegister()),
  GetPage(name: AppRoutes.sucsessRegistration, page: () => SucsessRegistration()),
  GetPage(name: AppRoutes.login, page: () => const Login()),
  GetPage(name: AppRoutes.SucsessRestPassword,page: () => const SucsessRestPassword()),
  //////////////home////////////////
  GetPage(name: AppRoutes.home, page: () => const HomeScreen()),
  GetPage(name: AppRoutes.NavBar, page: () => const NavBar()),
  GetPage(name: AppRoutes.host, page: () => const HostsScreen()),
  GetPage(name: AppRoutes.InfoOfLocation, page: () => const InfoOfLocationScreen()),

  /////////reservation
    GetPage(name: AppRoutes.reservationLocation, page: () => const ReservationLocationScreen()),
    GetPage(name: AppRoutes.FoodDrndAccessScreen, page: () =>  ListFoodDrndAccessScreen()),
    GetPage(name: AppRoutes.CartScreen, page: () =>  CartScreen()),

        GetPage(name: AppRoutes.DetailsOfReservation, page: () =>  DetailsOfReservationScreen()),

        GetPage(name: AppRoutes.CatToAddToSupplement, page: () =>  CategorySupplementScreen()),
        GetPage(name: AppRoutes.AddToSupplementScreen, page: () =>  AddToSupplementScreen()),

        GetPage(name: AppRoutes.CartHomeInfoScreen, page: () =>  CartHomeInfoScreen()),
        GetPage(name: AppRoutes.MyCartForHomeScreen, page: () =>  MyCartForHomeScreen()),
        GetPage(name: AppRoutes.LocationCartHomeScreen, page: () =>  LocationCartHomeScreen()),


          GetPage(name: AppRoutes.profileScreen, page: () => ProfileScreen()),



];

class AppRoutes {
  static const String logo = "/logo";
  static const String onboarding = "/onboarding";
  static const String onboardingScreen = "/onboarding_screen";
  ///////////////////////////////auth//////////////////////////////////////
  static const String register = "/register";
  static const String verifyRegister = "/verify_register";
  static const String login = "/login";
  static const String forgetPassword = "/forget_password";
  static const String verfiyCodeResetPassword = "/verfiy_code_forget_password";
  static const String NewPasswordScreenScreen = "/NewPasswordScreenScreen";

  static const String restPassword = "/rest_password";
  static const String SucsessRestPassword = "/sucsess_rest_password";
  static const String sucsessRegistration = "/sucsess_registration";

  //////////////////home//////////////////
  static const String NavBar = "/NavBar";
  static const String home = "/home";
  static const String host = "/host";
  static const String InfoOfLocation = "/InfoOfLocation";


  static const String CartHomeInfoScreen = "/CartHomeInfoScreen";

  
/////////////////////reservation
  static const String reservationLocation = "/reservationLocation";
  static const String FoodDrndAccessScreen = "/FoodDrndAccessScreen"; 
  static const String CartScreen = "/CartScreen"; 

  
  static const String DetailsOfReservation = "/DetailsOfReservation"; 

  static const String CatToAddToSupplement = "/CatToAddToSupplement"; 
  static const String AddToSupplementScreen = "/AddToSupplementScreen"; 


  static const String MyCartForHomeScreen = "/MyCartForHomeScreen"; 
  static const String LocationCartHomeScreen = "/LocationCartHomeScreen"; 


  static const String profileScreen = "/profile_screen";


  //------------------------------search--------------------
  static const String searchScreen = "/search_screen";
  //------------------------------settings------------------
  static const String settings = "/settings_screen";
  static const String statisticSettingsScreen = "/statistic_settings_screen";

}
