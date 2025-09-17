
// ignore_for_file: non_constant_identifier_names

import 'dart:ui';

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:get/get.dart';

List<ProfileCategories> ProfileCategoriesList = [
  ProfileCategories(
      image: AppImage.user
      , categories: "General".tr, color: AppColor.general,),
  ProfileCategories(
      image: AppImage.lock, categories: "Privacy".tr, color: AppColor.privacy),
  ProfileCategories(
      image: AppImage.heartOutline,
      categories: "Favorite".tr,
      color: AppColor.favorite),
  ProfileCategories(
      image: AppImage.wallet, categories: "Wallet".tr, color: AppColor.wallet),
];

class ProfileCategories {
  final String? categories;
  final String? image;
  final Color? color;

  ProfileCategories({this.color, this.categories, this.image});
}