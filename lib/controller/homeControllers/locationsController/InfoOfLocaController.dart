// ignore_for_file: file_names, avoid_print, annotate_overrides, unused_import, non_constant_identifier_names, prefer_typing_uninitialized_variables
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/FORHOST/INFOOFLOCMMODEL/CommentAccordingStarModel.dart';
import 'package:event_management/model/FORHOST/INFOOFLOCMMODEL/InfoOfLocationModel.dart';
import 'package:event_management/model/FORHOST/INFOOFLOCMMODEL/LocationStatisticModel.dart';
import 'package:event_management/model/FORHOST/INFOOFLOCMMODEL/ShowUserFeedbackModel.dart';
import 'package:event_management/services/HostScreenData/AllLocationsData.dart';
import 'package:event_management/services/favorite/AddItemToFav.dart';
import 'package:event_management/services/locationsData/AllCommentsData.dart';
import 'package:event_management/services/locationsData/CommentAccordingStarData.dart';
import 'package:event_management/services/locationsData/MyCommentAndRate/DeleteFeddbackData.dart';
import 'package:event_management/services/locationsData/MyCommentAndRate/SendCommentAndRateData.dart';
import 'package:event_management/services/locationsData/MyCommentAndRate/ShowUserFeedbackdata.dart';
import 'package:event_management/services/locationsData/MyCommentAndRate/UpdateFeedbackData.dart';
import 'package:event_management/services/locationsData/infoOfLocData.dart';
import 'package:event_management/services/locationsData/LOcationstatisticrData.dart';
import 'package:event_management/services/service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class InfoOfLocationController extends GetxController {
  getInfoLocation();
  getlocationStatistic();
  getCommentAccordingStar();
  getUserFeddback();
}

class InfoOfLocationControllerImp extends InfoOfLocationController {
  //////////////1
  MyServices myServices = Get.find();
  late StatusRequest statusRequest = StatusRequest.none;
  late int selectedLocationId; ///////from previus page
  late int selectedHostId; ///////from previus page
  late int selectedEventId; 
  late int maintenance; 

/////////////2
  InfoOfLOcationData infoOfLOcationData = InfoOfLOcationData(Get.find());
  InfoOfLocationModel? infoOfLocationModel;
  List urlImage = []; //to store 3 images from back

/////////////3
  LocationStatisticData infoOfRatingData = LocationStatisticData(Get.find());
  LocationStatisticModel? locationStatisticModel;

  ////////////4
  CommentAccordingStarData commentAccordingStarData =
      CommentAccordingStarData(Get.find());
  CommentAccordingStarModel? commentAccordingStarModel;
  List<CommentAccordingStarModel> listOfThreeComment = [];
  //late String messageForEmptyComm;

  int numOfStarRating = 0;
  void setNumOfSelectedStarToBringReview(int numStar) {
    if (numStar == 6) {
      print('the selected is COMMENT convert to 0');
      numOfStarRating = 0;
      getCommentAccordingStar();
    }
    numOfStarRating = numStar;
    print(
        'im in setNumOfSelectedStarToBringReview and the numOfStarRating is$numOfStarRating and $numStar');
    getCommentAccordingStar();
  }

  //////5
  AllCommentsData allCommentsData = AllCommentsData(Get.find());
  List<CommentAccordingStarModel> ListOfAllComments = [];

  ///////6
  late TextEditingController yourComment;
  double yourRating = 500;
  SendCommentAndRateData sendCommentAndRateData =
      SendCommentAndRateData(Get.find());

////////7
  ShowUserFeedbackData showUserFeedbackData = ShowUserFeedbackData(Get.find());
  ShowUserFeedbackModel? showUserFeedbackModel;

  /////////8
  bool DoIGiveOpinion = false;

  ///////////9
  UpdateFeedbackData updateFeedbackData = UpdateFeedbackData(Get.find());

  //////10
  DeleteFeedBackData deleteFeedBackData = DeleteFeedBackData(Get.find());

  ////////////////////////////////////////////////////

////////////2
  @override
  getInfoLocation() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await infoOfLOcationData.getData(selectedLocationId);
    print(
        "==========getInfoLocation=======selectedLocationId$selectedLocationId===== Controller  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        infoOfLocationModel = InfoOfLocationModel.fromJson(response);
        urlImage.add(infoOfLocationModel?.picture1 ?? '');
        urlImage.add(infoOfLocationModel?.picture2 ?? '');
        urlImage.add(infoOfLocationModel?.picture3 ?? '');
        print(urlImage);
        print(infoOfLocationModel);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

//////////3
  @override
  getlocationStatistic() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await infoOfRatingData.getData(selectedLocationId);
    print(
        "==========getlocationStatistic=======selectedLocationId$selectedLocationId===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        locationStatisticModel = LocationStatisticModel.fromJson(response);
        print(locationStatisticModel);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  ////////////4
  getCommentAccordingStar() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await commentAccordingStarData.postdata(
        selectedLocationId, numOfStarRating);
    print(
        "==========getCommentAccordingStar====$selectedLocationId====== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        //messageForEmptyComm = response[];
        listOfThreeComment = response
            .map<CommentAccordingStarModel>(
                (eventJson) => CommentAccordingStarModel.fromJson(eventJson))
            .toList();
      } else {
        listOfThreeComment.clear();
        print('am in getCommentAccordingStar in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

/////////////5
  getAllComments() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await allCommentsData.getdata(selectedLocationId);
    print("==========getAllComments========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListOfAllComments = response
            .map<CommentAccordingStarModel>(
                (eventJson) => CommentAccordingStarModel.fromJson(eventJson))
            .toList();
      } else {
        ListOfAllComments.clear();
        print('am in getCommentAccordingStar in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

////////////////////6

  void setCommentAndRate() async {
    statusRequest = StatusRequest.loading;
    update();
    var response;
    if (yourComment.text.isEmpty && yourRating != 500.0) {
      response = await sendCommentAndRateData.postdataOnltRate(
          selectedLocationId, yourRating);
    } else if (yourComment.text.isNotEmpty && yourRating == 500.0) {
      response = await sendCommentAndRateData.postdataOnlyComment(
          selectedLocationId, yourComment.text);
    } else if (yourComment.text.isNotEmpty && yourRating != 500.0) {
      response = await sendCommentAndRateData.postdataAll(
          selectedLocationId, yourComment.text, yourRating);
    }

    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response != null &&
          (response["status_code"] == 200 || response["status_code"] == 201)) {
        print('Comment and rate submitted successfully');
        //showSnackbar('Success', response["message"], Colors.green);
        DoIGiveOpinion = true; //8
        Get.snackbar(
          'Success',
          response["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        yourComment.text = ''; 
        getCommentAccordingStar();
        getUserFeddback();
        getlocationStatistic();
      } else {
        print(
            'Failed to submit comment and rate cant to comment if  all of them is empty');
        Get.snackbar(
          'Failure',
          response != null
              ? response["error"]
              : 'Failed to submit comment and rate..Can\'t be empty',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );

        if (response != null) {
          print(response["error"]);
          print(response);
          Get.snackbar(
            'Failure',
            response != null
                ? response["error"]
                : 'Failed to submit comment and rate.',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        statusRequest = StatusRequest.failure;
      }
    } else {
      print('Error occurred while submitting comment and rate');
      Get.snackbar(
        'Error',
        'An error occurred while submitting your feedback. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    update();
    //yourComment.dispose();
  }

///////////////7
  getUserFeddback() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await showUserFeedbackData.getData(selectedLocationId);
    print("==========getUserFeddback============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["id"] is int) {
        DoIGiveOpinion = true; //8
        print(response);
        showUserFeedbackModel = ShowUserFeedbackModel.fromJson(response);
      } else {
        print('fdss getUserFeddback');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

///////////9
  void setUpdateCommentAndRate() async {
    statusRequest = StatusRequest.loading;
    update();
    var response;
    if (yourComment.text.isEmpty && yourRating != 500.0) {
      response = await updateFeedbackData.postdataOnltRate(
          selectedLocationId, yourRating);
    } else if (yourComment.text.isNotEmpty && yourRating == 500.0) {
      response = await updateFeedbackData.postdataOnlyComment(
          selectedLocationId, yourComment.text);
    } else if (yourComment.text.isNotEmpty && yourRating != 500.0) {
      response = await updateFeedbackData.postdataAll(
          selectedLocationId, yourComment.text, yourRating);
    }

    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response != null &&
          (response["status_code"] == 200 || response["status_code"] == 201)) {
        print('Comment and rate submitted successfully');
        //showSnackbar('Success', response["message"], Colors.green);
        DoIGiveOpinion = true; //8
        Get.snackbar(
          'Success',
          response["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        yourComment.text = ''; 
        getCommentAccordingStar();
        getUserFeddback();
            getlocationStatistic();

      } else {
        print(
            'Failed to submit comment and rate cant to comment if  all of them is empty');
        Get.snackbar(
          'Failure',
          response != null
              ? response["error"]
              : 'Failed to submit comment and rate..Can\'t be empty',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );

        if (response != null) {
          print(response["error"]);
          print(response);
          Get.snackbar(
            'Failure',
            response != null
                ? response["error"]
                : 'Failed to submit comment and rate.',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        statusRequest = StatusRequest.failure;
      }
    } else {
      print('Error occurred while submitting comment and rate');
      Get.snackbar(
        'Error',
        'An error occurred while submitting your feedback. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    update();
  }

/////////////10
  DellFeed() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await deleteFeedBackData.delData(selectedLocationId);
    print(
        "==========DellFeed=======selectedLocationId$selectedLocationId===== Controller  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        DoIGiveOpinion = false; //8
        Get.snackbar(
          'Success',
          response["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
                  getlocationStatistic();

        //Get.delete();
        yourComment.text = '';

        getCommentAccordingStar();

        print(response["message"]);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  AddItemToFavData addItemToFavData = AddItemToFavData(Get.find());


  addItemToFav(int ItemId ,String TypeOfItem)  async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToFavData.postItemTofav(ItemId, TypeOfItem);
    print("===========addItemToFav===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        onInit();
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));

        print(response["message"]);
      } else {
        Get.snackbar(
            'Failure',
            response != null
                ? response["error"]
                : 'Failed to submit comment and rate..Can\'t be empty',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }


     removeItemToFav(int ItemId ,String TypeOfItem)  async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToFavData.postToRemoveItemrromfav(ItemId, TypeOfItem);
    print("===========removeItemToFav===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        onInit();
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));

        print(response["message"]);
      } else {
        Get.snackbar(
            'Failure',
            response != null
                ? response["error"]
                : 'Failed to submit comment and rate..Can\'t be empty',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    ////////////1
    selectedLocationId = Get.arguments['index'] ?? 0;
    selectedHostId = Get.arguments['SelectedHost'] ?? 0;
    selectedEventId = Get.arguments['selectedEventId'] ?? 0;
    maintenance = Get.arguments['maintenance'] ?? -1;
    ///////6
    yourComment = TextEditingController();
    getInfoLocation();
    getlocationStatistic();
    getCommentAccordingStar();
    getUserFeddback();
    super.onInit();
  }

  @override
  void dispose() {
    //////6
    yourComment.dispose();

    super.dispose();
  }
}
