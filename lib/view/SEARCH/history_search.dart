import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/SEArchController/historySearchController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchHistory extends StatelessWidget {
  const SearchHistory({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    HistorySearchControllerImp controller =
        Get.put(HistorySearchControllerImp());
    return Container(
      color: AppColor.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Search History'.tr,
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        fontFamily: "OleoScript",
                        color: AppColor.searchHistory),
                  ),
                  InkWell(
                    onTap: () {
                      controller.removeAllDataHistory();
                    },
                    child: Container(
                      width: 90,
                      height: 30,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColor.searchHistory)),
                      child: Center(
                        child: Text('Clear History'.tr,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                fontFamily: "OleoScript",
                                color: AppColor.searchHistory)),
                      ),
                    ),
                  )
                ],
              ),
            ),
            GetBuilder<HistorySearchControllerImp>(
              builder: (controller) => SizedBox(
                height: 455,
                child: GridView.builder(
                  itemCount: controller.history.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, mainAxisExtent: 50),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColor.searchHistory),
                                color: AppColor.searchPar),
                            child: Center(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    // const Icon(
                                    //   Icons.alarm_outlined,
                                    //   color: AppColor.searchRowButten,
                                    // ),
                                    Text('${controller.history[index]['history']}',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                            color: AppColor.searchRowButten)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            right: 3,
                            child: InkWell(
                                onTap: () {
                                  controller.removeData(
                                      index, controller.history[index]['id']);
                                },
                                child: const Padding(
                                  padding: EdgeInsets.all(5.0),
                                  child: Icon(
                                    Icons.clear,
                                    color: Colors.grey,
                                  ),
                                )),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
