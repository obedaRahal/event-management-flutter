//import 'package:ecommerce_manegmeant_system/core/constatn/app_images.dart';

//import '../../model/onboarding.dart';

import 'package:event_management/constatn/app_images.dart';

List<OnBoarding> onBoardingList = [
  OnBoarding(
      title: "EVENT MANGMENT SYSTEM",
      image: AppImage.onboarding1,
      body:
          "A special application for coordinating and\norganizing all types of events for the \nupper class ."),
  OnBoarding(
      title: "ORGANIZ WEDDING PARTIES",
      image: AppImage.onboarding2,
      body:
          "you can now coordinate all your wedding\nday needs easily and reasonable prices\nwithin the Syrian Republic ."),
  OnBoarding(
      title: "ORGANIZE YOUR BIRTHDAY",
      image: AppImage.onboarding3,
      body:
          "You can now organize and coordinate all\nyour birthday needs easily , quickly and at \nreasonable price . "),
  // OnBoarding(
  //     title: "family parties",
  //     image: AppImage.onboarding4,
  //     body:
  //         "\n \n \n \n \n \n \n Organizing all family events from different occasions (surprises - condolences....)"),
];


class OnBoarding {
  final String? title;
  final String? image;
  final String? body;

  OnBoarding({this.title, this.image, this.body});
}
