// ignore_for_file: unused_local_variable, prefer_const_constructors, prefer_const_literals_to_create_immutables, sized_box_for_whitespace, use_key_in_widget_constructors, library_private_types_in_public_api, avoid_print, non_constant_identifier_names, prefer_final_fields, unused_field, prefer_const_constructors_in_immutables, avoid_unnecessary_containers, file_names

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/controller/ReservationCONTR/StepsOfFoDrAcController.dart';
import 'package:event_management/routes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/ReservationCONTR/ReservationLocatController.dart';
import 'package:event_management/widgets/WidgetForReservation/CustomTextFeildReservation.dart';
//import 'package:intl/intl.dart';

class ReservationLocationScreen extends StatefulWidget {
  const ReservationLocationScreen({super.key});

  @override
  State<ReservationLocationScreen> createState() =>
      _ReservationLocationScreenState();
}

class _ReservationLocationScreenState extends State<ReservationLocationScreen> {
  //int currentStepper = 0;

  @override
  Widget build(BuildContext context) {
    final ReservationLocatControllerImpl controller =
        Get.put(ReservationLocatControllerImpl());

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          surfaceTintColor: Colors.white,
          leading: IconButton(
            onPressed: () {
              //AlertExitApp();
              Get.back();
            },
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.grey.shade500,
              size: 20,
            ),
          ),
          title: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              '   Reservation'.tr,
              style: TextStyle(
                color: AppColor.title,
                fontSize: 24,
                fontFamily: 'Poppins-SemiBold',
              ),
            ),
          ),
        ),
        body: Column(
          children: [
            GetBuilder<ReservationLocatControllerImpl>(
              builder: (controller) => Container(
                height: 110,
                child: EasyStepper(
                  activeStepBorderColor: AppColor.b,
                  activeStepIconColor: AppColor.b,
                  activeStepTextColor: AppColor.b,
                  finishedStepIconColor: AppColor.b,
                  finishedStepBackgroundColor: Colors.white,
                  finishedStepBorderColor: AppColor.b,
                  finishedStepTextColor: AppColor.b,
                  unreachedStepBorderColor: Colors.grey,
                  unreachedStepIconColor: Colors.grey,
                  enableStepTapping: false,
                  showLoadingAnimation: false,
                  lineStyle: LineStyle(
                      lineType: LineType.normal,
                      lineLength: 55,
                      unreachedLineColor: Colors.grey[400],
                      activeLineColor: AppColor.b,
                      finishedLineColor: AppColor.b),
                  activeStep: controller.currentStep.value,
                  stepShape: StepShape.circle,
                  stepRadius: 35,
                  borderThickness: 3,
                  steps: [
                    EasyStep(
                      icon: Icon(Icons.location_on),
                      title: 'Location'.tr,
                      activeIcon: Icon(Icons.location_on, color: Colors.brown),
                    ),
                    EasyStep(
                      icon: Icon(Icons.restaurant),
                      title: 'Food&Drink'.tr,
                      activeIcon: Icon(Icons.restaurant, color: Colors.brown),
                    ),
                    EasyStep(
                      icon: Icon(Icons.add_circle),
                      title: 'Accessory'.tr,
                      activeIcon: Icon(Icons.add_circle, color: Colors.brown),
                    ),
                  ],
                  onStepReached: (index) {
                    setState(() {
                      controller.setInddexToCurrentStep(index);
                    });
                  },
                ),
              ),
            ),
            Divider(
              thickness: 7,
              color: Colors.grey[200],
            ),
            Expanded(
              child: GetBuilder<ReservationLocatControllerImpl>(
                builder: (controller) {
                  switch (controller.currentStep.value) {
                    case 0:
                      return LocationStep();
                    case 1:
                      return FoodDrinkStep();
                    case 2:
                      return AccessoryStep();
                    default:
                      return Container();
                  }
                },
              ),
            ),
            Divider(
              thickness: 7,
              color: Colors.grey[200],
            ),
            GetBuilder<ReservationLocatControllerImpl>(
                builder: (controller) => Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            style: ButtonStyle(
                              side: MaterialStateProperty.all(
                                  BorderSide(color: AppColor.b)),
                              shape: MaterialStateProperty.all<
                                  RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18.0),
                                  side: BorderSide(color: Colors.grey),
                                ),
                              ),
                            ),
                            onPressed: () {
                              print('locatId ${controller.selectedLocationId}');
                              print('hostId ${controller.selectedHostId}');
                              Get.toNamed(AppRoutes.CartScreen, arguments: {
                                'selectedLocationId':
                                    controller.selectedLocationId
                              });
                            },
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/icon/cart.png',
                                  height: 15,
                                  width: 15,
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Text('cart'.tr,
                                    style: TextStyle(
                                        color: AppColor.b,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),

                          SizedBox(width: 30,),
                          if (controller.currentStep.value == 2)
                            Stack(
                              children: [
                                Container(
                                  width: 95,
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                        side: MaterialStateProperty.all(
                                            BorderSide(color: AppColor.b)),
                                        shape: MaterialStateProperty.all<
                                            RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(22.0),
                                            side:
                                                BorderSide(color: Colors.grey),
                                          ),
                                        ),
                                      ),
                                      onPressed:
                                          controller.currentStep.value > 1
                                              ? () {
                                                  controller.goToBackStep();
                                                }
                                              : null,
                                      child: Row(
                                        children: [
                                          Text(
                                            '',
                                          ),
                                        ],
                                      )),
                                ),
                                Positioned(
                                  top: 12,
                                  left: 8,
                                  child: InkWell(
                                    onTap: () {
                                      controller.goToBackStep();
                                    },
                                    child: Row(
                                      // mainAxisAlignment: MainAxisAlignment.center,
                                      // crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: 12,
                                        ),
                                        // Icon(
                                        //   Icons.arrow_right_alt_outlined,
                                        //   color: Colors.white,
                                        // ),
                                        FaIcon(
                                          FontAwesomeIcons.arrowLeftLong,
                                          color: AppColor.b,
                                          size: 20,
                                        ),
                                        SizedBox(
                                          width: 4,
                                        ),

                                        Text(
                                          'back'.tr,
                                          style: TextStyle(
                                            color: AppColor.b,
                                          ),
                                        ),
                                      ],
                                    ),
                                    // FaIcon(
                                    //   FontAwesomeIcons.arrowLeftLong,
                                    //   color: AppColor.b,
                                    //   size: 20,
                                    // ),
                                  ),
                                ),
                              ],
                            ),

                          //ElevatedButton(onPressed: (){}, child: Text("cart")),
                          ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                AppColor.b,
                              ),
                            ),
                            onPressed: () {
                              if (controller.currentStep.value <= 2) {
                                controller.goToNextStep();

                                //   if (currentStepper == 0 &&
                                //       controller.formState.currentState!.validate()) {
                                //         controller.reservationMethod();
                                //     setState(() {
                                //       currentStepper++;
                                //       controller.currentStep.value = currentStepper;

                                //     });
                                //   } else if (currentStepper > 0) {
                                //     setState(() {
                                //       currentStepper++;
                                //       controller.currentStep.value = currentStepper;
                                //     });
                                //   }
                              }
                              // debugPrint('${controller.date}');
                              // debugPrint('${controller.startTime}');
                              // debugPrint('${controller.endTime}');
                              // debugPrint('${controller.numOfInv}');
                              // debugPrint('${controller.invType}');

                              print(controller.currentStep);
                              print(controller.selectedLocationId);
                              print('obed + ${controller.invType}');
                              print(
                                  'event_id ${controller.reservationEventId}');
                            },
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.center,
                              // crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Next'.tr,
                                  style: TextStyle(color: Colors.white),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                // Icon(
                                //   Icons.arrow_right_alt_outlined,
                                //   color: Colors.white,
                                // ),
                                FaIcon(
                                  FontAwesomeIcons.arrowRightLong,
                                  color: Colors.white,
                                  size: 20,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ))
          ],
        ),
      ),
    );
  }
}

class LocationStep extends StatefulWidget {
  @override
  _LocationStepState createState() => _LocationStepState();
}

class _LocationStepState extends State<LocationStep> {
  String _invitationType = 'Public'.tr;

  final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
  //final DateFormat timeFormat = DateFormat('HH:mm'); //24 fromat
  final DateFormat timeFormat = DateFormat('hh:mm a'); //12 format

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: GetBuilder<ReservationLocatControllerImpl>(builder: (controller) {
        if (controller.statusRequest == StatusRequest.loading) {
          return Center(child: CircularProgressIndicator());
        } else {
          return Form(
            key: controller.formState,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reservation Details'.tr,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColor.title,
                      fontFamily: 'OleoScript',
                    ),
                  ),
                  Divider(
                    color: AppColor.a,
                    thickness: 2,
                    endIndent: 150,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Date'.tr,
                    style: TextStyle(
                      fontSize: 24,
                      color: AppColor.b,
                      fontFamily: 'OleoScript',
                    ),
                  ),
                  TextFormField(
                    controller: controller.date,
                    readOnly: true,
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(DateTime.now().year + 1),
                        //barrierColor: Colors.red
                      );
                      if (pickedDate != null) {
                        controller.date.text = dateFormat.format(pickedDate);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: "Enter date of your event".tr,
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 0), // Adjust padding here
                        child: Container(
                          //height: 10,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal:
                                        10), // Adjust padding for the icon
                                child: Icon(Icons.date_range,
                                    color: Colors.grey, size: 22),
                              ),
                              Container(
                                height: 45, // Adjust height of the divider
                                width: 1, // Adjust width of the divider
                                color: Colors.grey, // Divider color
                              ),
                              SizedBox(width: 6),
                            ],
                          ),
                        ),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal:
                              0.0), // Adjust vertical and horizontal padding
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(0)),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(0.0)),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(0.0)),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a date'.tr;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Description'.tr,
                    style: TextStyle(
                      fontSize: 24,
                      color: AppColor.b,
                      fontFamily: 'OleoScript',
                    ),
                  ),
                  CustomTextFieldReservation(
                    myController: controller.desc,
                    hintText: 'e.g : a special dinner fro family'.tr,
                    icon: Icons.edit_document,
                    iconSize: 30.0,
                    dividerHeight: 45.0,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a description'.tr;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Start time'.tr,
                            style: TextStyle(
                              fontSize: 24,
                              color: AppColor.b,
                              fontFamily: 'OleoScript',
                            ),
                          ),
                          Container(
                            //height: 40,
                            width: 150,
                            child: TextFormField(
                              controller: controller.startTime,
                              readOnly: true,
                              onTap: () async {
                                TimeOfDay? pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                );
                                if (pickedTime != null) {
                                  DateTime selectedDateTime = DateTime(
                                    DateTime.now().year,
                                    DateTime.now().month,
                                    DateTime.now().day,
                                    pickedTime.hour,
                                    pickedTime.minute,
                                  );
                                  controller.startTime.text =
                                      timeFormat.format(selectedDateTime);
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "Event start time".tr,
                                hintStyle:
                                    TextStyle(color: Colors.grey, fontSize: 14),
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Container(
                                    child: Row(
                                      //mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 8),
                                          child: Icon(Icons.timer_rounded,
                                              color: Colors.grey, size: 25),
                                        ),
                                        Container(
                                          height: 45,
                                          width: 1,
                                          color: Colors.grey,
                                        ),
                                        SizedBox(width: 6),
                                      ],
                                    ),
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 10),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter start time'.tr;
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'End time'.tr,
                            style: TextStyle(
                              fontSize: 24,
                              color: AppColor.b,
                              fontFamily: 'OleoScript',
                            ),
                          ),
                          Container(
                            //height: 40,
                            width: 150,
                            child: TextFormField(
                              controller: controller.endTime,
                              readOnly: true,
                              onTap: () async {
                                TimeOfDay? pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                );
                                if (pickedTime != null) {
                                  DateTime selectedDateTime = DateTime(
                                    DateTime.now().year,
                                    DateTime.now().month,
                                    DateTime.now().day,
                                    pickedTime.hour,
                                    pickedTime.minute,
                                  );
                                  controller.endTime.text =
                                      timeFormat.format(selectedDateTime);
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "Event end time".tr,
                                hintStyle:
                                    TextStyle(color: Colors.grey, fontSize: 14),
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Container(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 8),
                                          child: Icon(Icons.timer_off_rounded,
                                              color: Colors.grey, size: 25),
                                        ),
                                        Container(
                                          height: 45,
                                          width: 1,
                                          color: Colors.grey,
                                        ),
                                        SizedBox(width: 6),
                                      ],
                                    ),
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 10),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter end time'.tr;
                                }
                                return null;
                              },
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Number of invites'.tr,
                    style: TextStyle(
                      fontSize: 24,
                      color: AppColor.b,
                      fontFamily: 'OleoScript',
                    ),
                  ),
                  CustomTextFieldReservation(
                    //inputType: TextInputType.number,
                    myController: controller.numOfInv,
                    hintText: 'Enter number of invites'.tr,
                    icon: Icons.people_rounded,
                    iconSize: 30.0,
                    dividerHeight: 45.0,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the number of invites'.tr;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Invitation type'.tr,
                    style: TextStyle(
                      fontSize: 24,
                      color: AppColor.b,
                      fontFamily: 'OleoScript',
                    ),
                  ),
                  Row(
                    children: [
                      buildRadioOption('Public'.tr),
                      SizedBox(width: 40),
                      buildRadioOption('Private'.tr),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Divider(
                  //   thickness: 1,
                  //   indent: 60,
                  //   endIndent: 60,
                  // ),
                ],
              ),
            ),
          );
        }
      }),
    );
  }

  Widget buildRadioOption(String value) {
    return GetBuilder<ReservationLocatControllerImpl>(
        builder: (controller) => Row(
              children: [
                Radio<String>(
                  value: value,
                  groupValue: _invitationType,
                  onChanged: (String? newValue) {
                    setState(() {
                      //if(newValue=='Public'|| newValue=='عام'||newValue=='民眾'||newValue=='publique'||newValue=='öffentlich'||newValue=='публичный'||newValue=='pública'||newValue=='público')
                      _invitationType = newValue!;
                      //controller.invType.text=_invitationType;
                      // PubOrPriv=newValue;
                    });
                    print(_invitationType);
                    //print(PubOrPriv);
                    print(newValue);
                    if (_invitationType == 'Public' ||
                        _invitationType == 'عام' ||
                        _invitationType == '民眾' ||
                        _invitationType == 'publique' ||
                        _invitationType == 'öffentlich' ||
                        _invitationType == 'जनता' ||
                        _invitationType == 'публичный' ||
                        _invitationType == 'pública') {
                      controller.invType.text = 'Public';
                    } else if (_invitationType == 'Private' ||
                        _invitationType == 'خاص' ||
                        _invitationType == '私人的' ||
                        _invitationType == 'Privée' ||
                        _invitationType == 'Privat' ||
                        _invitationType == 'निजी' ||
                        _invitationType == 'Частный' ||
                        _invitationType == 'Privada') {
                      controller.invType.text = 'Private';
                    }
                    //controller.invType.text = _invitationType;
                    print('controller.invType is ${controller.invType}');
                  },
                  activeColor: Color(0xFF9C6644),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
              ],
            ));
  }
}

class FoodDrinkStep extends StatefulWidget {
  const FoodDrinkStep({Key? key}) : super(key: key);

  @override
  State<FoodDrinkStep> createState() => _FoodDrinkStepState();
}

class _FoodDrinkStepState extends State<FoodDrinkStep>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool isFoodSelected = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabChange);
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    super.dispose();
  }

  void _handleTabChange() {
    setState(() {
      isFoodSelected = _tabController.index == 0;
    });
  }

  void toggleTab() {
    setState(() {
      isFoodSelected = !isFoodSelected;
      _tabController.index = isFoodSelected ? 0 : 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          GestureDetector(
            onTap: toggleTab,
            child: Container(
              height: 30,
              width: 344,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: AppColor.b, width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: isFoodSelected ? AppColor.b : Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Text(
                          'Food'.tr,
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 20,
                            color: isFoodSelected ? Colors.white : AppColor.b,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: isFoodSelected ? Colors.transparent : AppColor.b,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Text(
                          'Drink'.tr,
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 20,
                            color: isFoodSelected ? AppColor.b : Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                FoodTab(),
                DrinkTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FoodTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<StepsOfFoDrAcControllerImpl>(
      init: StepsOfFoDrAcControllerImpl(),
      builder: (controller) => controller.statusRequest == StatusRequest.loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text("Oriental Meals", style: TextStyle(fontSize: 18),),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: controller.ListOfFood.length,
                      itemBuilder: (context, index) {
                        final foodItem = controller.ListOfFood[index];
                        return FoDrAccCard(
                          title: foodItem.name ?? '',
                          number: foodItem.number ?? 0,
                          img: foodItem.logo!,
                          colorOfNum: hexToColor(foodItem.color ?? '#FFFFFF'),
                          onTap: () {
                            print('categoryfoodId ${foodItem.id}');
                            controller.TitleOfNextScreen =
                                foodItem.name ?? 'title';
                            print(
                                'title of categoryfoodId ${controller.TitleOfNextScreen}');
                            Get.toNamed(AppRoutes.FoodDrndAccessScreen,
                                arguments: {
                                  'TitleOfTheCategoryPage':
                                      controller.TitleOfNextScreen,
                                  'categoryItemId': foodItem.id,
                                  'casesId': 1,
                                  'TypeOfItem': 'food'
                                });
                          },
                          //colorOfNum: Colors.red,
                        );
                      },
                    ),
                    // Add other food categories here (Grills, Seafoods, etc.)
                  ],
                ),
              ),
            ),
    );
  }
}

class DrinkTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<StepsOfFoDrAcControllerImpl>(
      init: StepsOfFoDrAcControllerImpl(),
      builder: (controller) => controller.statusRequest == StatusRequest.loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text("Oriental Meals", style: TextStyle(fontSize: 18),),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: controller.ListOfDrink.length,
                      itemBuilder: (context, index) {
                        final drinkItem = controller.ListOfDrink[index];
                        return FoDrAccCard(
                          title: drinkItem.name ?? '',
                          number: drinkItem.number ?? 0,
                          img: drinkItem.logo!,
                          colorOfNum: hexToColor(drinkItem.color ?? '#FFFFFF'),
                          onTap: () {
                            print('categoryDrinkId ${drinkItem.id}');
                            print('categoryfoodId ${drinkItem.id}');
                            controller.TitleOfNextScreen =
                                drinkItem.name ?? 'title';
                            print(
                                'title of categoryfoodId ${controller.TitleOfNextScreen}');
                            Get.toNamed(AppRoutes.FoodDrndAccessScreen,
                                arguments: {
                                  'TitleOfTheCategoryPage':
                                      controller.TitleOfNextScreen,
                                  'categoryItemId': drinkItem.id,
                                  'casesId': 2,
                                  'TypeOfItem': 'drink'
                                });
                            //Get.to(FoodDrndAccessScreen());
                          },
                        );
                      },
                    ),
                    // Add other food categories here (Grills, Seafoods, etc.)
                  ],
                ),
              ),
            ),
    );
  }
}

class AccessoryStep extends StatefulWidget {
  @override
  State<AccessoryStep> createState() => _AccessoryStepState();
}

class _AccessoryStepState extends State<AccessoryStep> {
  bool isFoodSelected = true;

  void toggleTab() {
    setState(() {
      isFoodSelected = !isFoodSelected;
      //_tabController.index = isFoodSelected ? 0 : 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StepsOfFoDrAcControllerImpl>(
      init: StepsOfFoDrAcControllerImpl(),
      builder: (controller) => controller.statusRequest == StatusRequest.loading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    height: 120,
                    padding: EdgeInsets.all(15.0),
                    margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFF2E5),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Color(0xFFD08B6A),
                        width: 2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DEAR USER :'.tr,
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFD08B6A),
                          ),
                        ),
                        Text(
                          'All accessory ordered will be brought from the nearest warehouse to the event location you have chosen in advance, thank you for trusting us.'
                              .tr,
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Color(0xFF8D7D7A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 5),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Text("Oriental Meals", style: TextStyle(fontSize: 18),),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                            itemCount: controller.ListOfAccessory
                                .length, // Replace with your actual data
                            itemBuilder: (context, index) {
                              final accessortItem =
                                  controller.ListOfAccessory[index];
                              return FoDrAccCard(
                                title: accessortItem.name ?? '',
                                number: accessortItem.number ?? 0,
                                img: accessortItem.logo!,
                                colorOfNum: hexToColor(
                                    accessortItem.color ?? '#FFFFFF'),
                                onTap: () {
                                  print(
                                      'categoryAccessoryId ${accessortItem.id}');
                                  print('categoryfoodId ${accessortItem.id}');
                                  print(
                                      'selectedEventId ${controller.selectedEventId}');
                                  print(
                                      'selectedHostId ${controller.selectedHostId}');

                                  controller.TitleOfNextScreen =
                                      accessortItem.name ?? 'title';
                                  controller.categoryItemId =
                                      accessortItem.id ?? 0;
                                  print(
                                      'title of categoryfoodId ${controller.TitleOfNextScreen}');
                                  print(
                                      "lpc idddd ${controller.selectedLocationId}");
                                  Get.toNamed(AppRoutes.FoodDrndAccessScreen,
                                      arguments: {
                                        'TitleOfTheCategoryPage':
                                            controller.TitleOfNextScreen,
                                        'categoryItemId':
                                            controller.categoryItemId,
                                        'casesId': 3,
                                        'TypeOfItem': 'accessory',
                                        'selectedLocationId':
                                            controller.selectedLocationId
                                      });
                                },
                              );
                            },
                          ),
                          // Add other food categories here (Grills, Seafoods, etc.)
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
    );
    //Center(child: Text('Accessory Step Content'));
  }
}

class FoDrAccCard extends StatelessWidget {
  final String title;
  final int number;
  final String img;
  final Color colorOfNum;
  final VoidCallback onTap;

  FoDrAccCard(
      {required this.title,
      required this.number,
      required this.img,
      required this.colorOfNum,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: onTap,
          // () {
          //   print('$number');
          //   Get.to(FoodDrndAccessScreen());
          // },
          child: Container(
            width: 170,
            height: 170,
            margin: EdgeInsets.all(5),
            decoration: BoxDecoration(
              border: Border.all(color: colorOfNum, width: 2.5),
              borderRadius: BorderRadius.circular(18),
              color: Color(0xffefefef),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        fontSize: 30,
                        fontFamily: 'OleoScript',
                        fontWeight: FontWeight.bold,
                        color: Color(0xff585858)),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$number',
                          style: TextStyle(
                            fontSize: 34,
                            fontFamily: 'OleoScript',
                            color: colorOfNum,
                          ),
                        ),
                        Text(
                          '$number',
                          style: TextStyle(
                            fontSize: 34,
                            fontFamily: 'OleoScript',
                            color: colorOfNum,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 105,
          left: 105,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Container(
              height: 60,
              width: 60,
              color: colorOfNum,
              child: Image.network(
                img,
                scale: 4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Color hexToColor(String hexString) {
  final buffer = StringBuffer();
  if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
  buffer.write(hexString.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}
