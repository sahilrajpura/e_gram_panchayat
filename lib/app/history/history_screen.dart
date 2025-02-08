import 'package:egrampanchayat/utility/routes.dart';
import 'package:egrampanchayat/utility/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      body: Column(
        children: [
          // Title

          Padding(
            padding: EdgeInsets.only(
              top: Get.height / 18.57,
              bottom: Get.height / 31.5,
              right: 20,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(),
                Text(
                  'History',
                  style: TextStyle(
                    color: light,
                    fontFamily: 'krub',
                    fontWeight: FontWeight.w700,
                    fontSize: Get.height / 26.86,
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(8),
                  width: Get.height / 18.57,
                  height: Get.height / 18.57,
                  decoration: BoxDecoration(
                    color: light.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(Get.height / 7.58),
                  ),
                  child: Image.asset(
                    width: Get.height / 75.6,
                    'assets/images/history_filter_icon.png',
                  ),
                ),
              ],
            ),
          ),

          // History List Box

          Expanded(
            child: Container(
              width: Get.width,
              decoration: BoxDecoration(
                  color: light,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Get.height / 18.57),
                    topRight: Radius.circular(Get.height / 18.57),
                  )),
              child: ListView(
                children: [],
              ),
            ),
          ),

          // Footer Tabs

          Padding(
            padding: EdgeInsets.only(
              top: Get.height / 37.8,
              bottom: Get.height / 37.8,
              left: 25,
              right: 25,
            ),
            child: Row(
              children: [
                // Home Tab

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.offAllNamed(AppRouter.home);
                    },
                    child: Container(
                      height: Get.height / 12.84,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          width: 1,
                          color: light,
                        ),
                        borderRadius: BorderRadius.circular(Get.height / 29.05),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            width: Get.height / 31.5,
                            'assets/images/home_icon_active.png',
                          ),
                          SizedBox(width: Get.height / 75.6),
                          Text(
                            'Home',
                            style: TextStyle(
                              color: light,
                              fontSize: Get.height / 42,
                              fontFamily: 'krub',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  width: Get.height / 50.4,
                ),

                // History Tab

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.offAllNamed(AppRouter.history);
                    },
                    child: Container(
                      height: Get.height / 12.84,
                      decoration: BoxDecoration(
                        color: light,
                        borderRadius: BorderRadius.circular(Get.height / 29.05),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                              width: Get.height / 31.5,
                              'assets/images/history_icon_active.png'),
                          SizedBox(width: Get.height / 75.6),
                          Text(
                            'History',
                            style: TextStyle(
                              color: primary,
                              fontSize: Get.height / 42,
                              fontFamily: 'krub',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
