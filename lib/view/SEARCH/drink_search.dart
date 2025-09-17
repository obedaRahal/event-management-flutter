// import 'package:event_management/constatn/app_color.dart';
// import 'package:event_management/constatn/app_images.dart';
// import 'package:event_management/controller/SEArchController/drinkSearchController.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class DrinkSearch extends GetView<DrinkSearchControllerImp> {
//   const DrinkSearch({Key? key}) : super(key: key);

// ignore_for_file: prefer_const_constructors

//   @override
//   Widget build(BuildContext context) {
//     Get.put(DrinkSearchControllerImp());
//     return Container(
//       height: 500,
//       color: AppColor.white,
//       child: GetBuilder<DrinkSearchControllerImp>(
//         builder: (controller) => ListView.builder(
//           itemCount: controller.drinkData.length,
//           itemBuilder: (context, index) => Container(
//             height: 150,
//             decoration: const BoxDecoration(
//               border: Border(
//                 bottom: BorderSide(color: AppColor.black, width: 1),
//               ),
//             ),
//             margin:
//                 const EdgeInsets.only(top: 15, left: 15, right: 15, bottom: 5),
//             child: Stack(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           '${controller.drinkData[index]['name']}',
//                           style: const TextStyle(
//                               fontSize: 23,
//                               fontWeight: FontWeight.bold,
//                               fontFamily: "OleoScript",
//                               color: AppColor.searchHistory),
//                         ),
//                         const SizedBox(height: 10),
//                         Container(
//                           width: 200,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               const Icon(
//                                 Icons.list_alt_outlined,
//                                 size: 20,
//                                 color: AppColor.searchRowButten,
//                               ),
//                               const SizedBox(
//                                 width: 5,
//                               ),
//                               Expanded(
//                                 flex: 1,
//                                 child: Text(
//                                   '${controller.drinkData[index]['description']}',
//                                   style: const TextStyle(
//                                       fontSize: 10,
//                                       fontWeight: FontWeight.bold,
//                                       fontFamily: "OleoScript",
//                                       color: AppColor.searchRowButten),
//                                   maxLines: 2, // Limit the number of lines
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Row(
//                           mainAxisAlignment:
//                                 MainAxisAlignment.spaceBetween,
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.all(5),
//                               width: 150,
//                               height: 25,
//                               decoration: BoxDecoration(
//                                   color: AppColor.searchHistory,
//                                   borderRadius: BorderRadius.circular(20),
//                                   border: Border.all(
//                                       color: AppColor.searchHistory)),
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   const Text(
//                                     'Add to cart',
//                                     style: TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 12,
//                                         color: AppColor.white),
//                                   ),
//                                   Text(
//                                     //------------------------------price controller ----------------------
//                                     '${controller.drinkData[index]['price']}',
//                                     style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 12,
//                                         color: AppColor.white),
//                                   )
//                                 ],
//                               ),
//                             ),
//                             IconButton(
//                               onPressed: () {
//                                 controller.addAmount(index);
//                               },
//                               icon: const Icon(Icons.add),
//                               color: AppColor.searchHistory,
//                             ),
//                             Text(
//                               //-------------------------amount controller ----------------------------
//                               '${controller.amount}',
//                               style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                   color: AppColor.searchRowButten),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(bottom: 8),
//                               child: IconButton(
//                                 onPressed: () {
//                                   controller.minesAmount(index);
//                                 },
//                                 icon: const Icon(Icons.minimize),
//                                 color: AppColor.searchHistory,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 Positioned(
//                   left: 230,
//                   bottom: 30,
//                   child: Stack(
//                     children: [
//                       Container(
//                         width: 140,
//                         height: 120,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: AppColor.purbel,
//                         ),
//                         child: Image.network(
//                           controller.drinkData[index]['picture'],
//                           fit: BoxFit.fill,
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/SEArchController/drinkSearchController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DrinkSearch extends GetView<DrinkSearchControllerImp> {
  const DrinkSearch({Key? key}) : super(key: key);

  @override
 Widget build(BuildContext context) {
    Get.put((DrinkSearchControllerImp));
    return SafeArea(
      child: Container(
        height: 500,
        color: AppColor.white,
        child: GetBuilder<DrinkSearchControllerImp>(
          builder: (controller) => ListView.builder(
            itemCount: controller.drinkData.length,
            itemBuilder: (context, index) => Container(
              height: 170,
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppColor.black, width: 1),
                ),
              ),
              margin: const EdgeInsets.symmetric(
                  horizontal: 15, vertical: 5),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${controller.drinkData[index]['name']}',
                          style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              fontFamily: "OleoScript",
                              color: AppColor.searchHistory),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.list_alt_outlined,
                              size: 20,
                              color: AppColor.searchRowButten,
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                '${controller.drinkData[index]['description']}',
                                style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "OleoScript",
                                    color: AppColor.searchRowButten),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                controller.addItemToCart(
                                    controller.drinkData[index]['id'],
                                    controller.drinkData[index]['amount']);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: AppColor.searchHistory,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      color: AppColor.searchHistory),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                     Text(
                                      'Add'.tr,
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10,
                                          color: AppColor.white),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      '${controller.drinkData[index]['price']}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10,
                                          color: AppColor.white),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            IconButton(
                              onPressed: () {
                                controller.addAmount(index);
                              },
                              icon: const Icon(Icons.add),
                              color: AppColor.searchHistory,
                            ),
                            Text(
                              '${controller.drinkData[index]['amount']}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppColor.searchRowButten),
                            ),
                            IconButton(
                              onPressed: () {
                                controller.minesAmount(index);
                              },
                              icon: const Icon(Icons.remove),
                              color: AppColor.searchHistory,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.grey[200],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          "${controller.drinkData[index]['picture']}",
                          fit: BoxFit.cover,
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
    );
  }
}
