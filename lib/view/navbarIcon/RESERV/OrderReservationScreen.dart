// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, must_be_immutable, prefer_const_constructors_in_immutables, non_constant_identifier_names, sized_box_for_whitespace, avoid_print, file_names

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/OrderRESERV/OrderReservationController.dart';
import 'package:event_management/model/ForOrderRes/OrderReservationSortedModel.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/view/RESERVATION/ReservationLocationScreen.dart';
import 'package:event_management/widgets/timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

class OrderReservationScreen extends StatelessWidget {
  const OrderReservationScreen({super.key});

  // final OrderReservationControllerImpl controller =
  //     Get.put(OrderReservationControllerImpl());

  @override
  Widget build(BuildContext context) {
    Get.put(OrderReservationControllerImpl());
    return SafeArea(
        child: GetBuilder<OrderReservationControllerImpl>(
      builder: (controller) => Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Reservations'.tr,
                style: TextStyle(
                  color: AppColor.title,
                  fontSize: 24,
                  fontFamily: 'Poppins-SemiBold',
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            child: Text(
              "Select the invitation type...".tr,
              style: TextStyle(fontSize: 16, color: AppColor.a),
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: controller.toggleTab,
              child: GetBuilder<OrderReservationControllerImpl>(
                builder: (_) => Container(
                  height: 30,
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
                            color: controller.isMineSelected
                                ? AppColor.b
                                : Colors.white,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                            child: Text(
                              'My Reservation'.tr,
                              style: TextStyle(
                                fontFamily: 'OleoScript',
                                fontSize: 18,
                                color: controller.isMineSelected
                                    ? Colors.white
                                    : AppColor.b,
                                //fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: controller.isMineSelected
                                ? Colors.transparent
                                : AppColor.b,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                            child: Text(
                              'Public '.tr,
                              style: TextStyle(
                                fontFamily: 'OleoScript',
                                fontSize: 18,
                                color: controller.isMineSelected
                                    ? AppColor.b
                                    : Colors.white,
                                //fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Divider(
              thickness: 7,
              color: Colors.grey[200],
            ),
          ),

          Expanded(
            flex: 2,
            child: GetBuilder<OrderReservationControllerImpl>(
              init: OrderReservationControllerImpl(),
              builder: (controller) => ListView.builder(
                itemCount: controller.orderResList.length,
                itemBuilder: (context, index) {
                  return Slidable(
                    key: ValueKey(controller.orderResList[index].id),
                    startActionPane: ActionPane(
                      motion: const ScrollMotion(),
                      dismissible: DismissiblePane(
                        onDismissed: () {
                          final item = controller.orderResList[index];
                          // Remove the item from the list immediately
                          controller.orderResList.removeAt(index);
                          // Trigger a rebuild
                          controller.update();
                          // Perform the deletion operation
                          controller.deleteEvent(item.id ?? 0);
                        },
                      ),
                      children: [
                        SlidableAction(
                          padding: EdgeInsets.all(30),
                          onPressed: (context) {
                            final item = controller.orderResList[index];
                            // Remove the item from the list immediately
                            controller.orderResList.removeAt(index);
                            // Trigger a rebuild
                            controller.update();
                            // Perform the deletion operation
                            controller.deleteEvent(item.id ?? 0);
                          },
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          icon: Icons.delete,
                          label: 'Delete'.tr,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ],
                    ),
                    child: buildResercationOrderCard(
                      controller.orderResList[index],
                      index,
                    ),
                  );
                },
              ),
            ),
          )

          //Container(color: Colors.black,height: 100,)
        ],
      ),
    ));
  }

  Widget buildResercationOrderCard(
      OrderReservationSortedModel item, int index) {
    Duration countdownDuration =
        parseDuration(item.days ?? '0', item.time ?? '00:00');
    return GetBuilder<OrderReservationControllerImpl>(
        init: OrderReservationControllerImpl(),
        builder: (controller) => GestureDetector(
              onTap: () {
                controller.orderId = item.id!;
                print('isMineSelected ${controller.isMineSelected}');
                print('isMineSelectedAsInt ${controller.isMineSelectedAsINT}');
                // print(controller.orderReservationSortedModel!
                //                               .event);
                print('orderId ${controller.orderId}');

                Get.toNamed(AppRoutes.DetailsOfReservation, arguments: {
                  'isMineSelected': controller.isMineSelected,
                  'orderId': controller.orderId,
                });
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                child: Container(
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: hexToColor(item.color ?? '#FFFFFF')),
                    color: Color(0xfff2f2f2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name ?? 'no name',
                              style: TextStyle(
                                fontFamily: 'OleoScript',
                                fontSize: 18,
                                color: Color(0xff48485c),
                              ),
                            ),
                            SizedBox(height: 3),
                            Row(
                              children: [
                                //Image.asset('assets/icon/location.png', height: 20),
                                Icon(
                                  Icons.calendar_month_outlined,
                                  size: 19,
                                  color: Color(0xff777777),
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'Date :'.tr,
                                  //"Damascus",
                                  style: TextStyle(
                                    fontFamily: 'OleoScript',
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  item.date ?? 'no date',
                                  //"Damascus",
                                  style: TextStyle(
                                    fontFamily: 'OleoScript',
                                    fontSize: 14,
                                    color: AppColor.b,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Row(
                              children: [
                                Image.asset('assets/icon/clock_open.png',
                                    height: 19),
                                SizedBox(width: 8),
                                Text(
                                  "start time : ".tr,
                                  style: TextStyle(
                                    fontFamily: 'OleoScript',
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  item.startTime ?? 'no time',
                                  //"12:00 PM",
                                  style: TextStyle(
                                    fontFamily: 'OleoScript',
                                    fontSize: 13,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Row(
                              children: [
                                Image.asset('assets/icon/clock_close.png',
                                    height: 20),
                                SizedBox(width: 8),
                                Text(
                                  "End time : ".tr,
                                  style: TextStyle(
                                    fontFamily: 'OleoScript',
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  item.endTime ?? 'no time',
                                  //"12:00 AM",
                                  style: TextStyle(
                                    fontFamily: 'OleoScript',
                                    fontSize: 13,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 6,
                            ),
                            Row(
                              children: [
                                Image.network(
                                  item.icon ?? '',
                                  scale: 5,
                                ),
                                SizedBox(
                                  width: 2,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Status :".tr,
                                      style: TextStyle(
                                        fontFamily: 'OleoScript',
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text(
                                      item.verified ?? 'confirm',
                                      //"12:00 PM",
                                      style: TextStyle(
                                          fontFamily: 'OleoScript',
                                          fontSize: 13,
                                          color: hexToColor(
                                              item.color ?? '#FFFFFF')),
                                    ),
                                  ],
                                ),
                                Container(
                                  height: 25,
                                  child: VerticalDivider(
                                    thickness: 1,
                                    color: Color(0xff48485c),
                                  ),
                                ),
                                CountdownTimer(
                                    targetTime:
                                        DateTime.now().add(countdownDuration
                                            //days: 0, hours: 0, minutes: 3
                                            )),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          //height: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: Stack(
                            children: [
                              Image.network(
                                item.logo ?? '',
                                // .asset(
                                //   'assets/image/orientrest.jpg',
                                height: 150,
                                
                                fit: BoxFit.fill,
                                width: double.infinity,
                              ),
                                // if (controller.orderReservationSortedModel !=
                                //     null)
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    height: 18,
                                    width: 50,
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      item.event??
                                          'no event',
                                      //"400",
                                      style: TextStyle(
                                        fontFamily: 'OleoScript',
                                        fontSize: 11,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
  }

  Duration parseDuration(String days, String time) {
    int daysInt = int.tryParse(days) ?? 0;
    List<String> timeParts = time.split(':');
    int hours = int.tryParse(timeParts[0]) ?? 0;
    int minutes = int.tryParse(timeParts[1]) ?? 0;
    return Duration(days: daysInt, hours: hours, minutes: minutes);
  }
}
