import 'package:egrampanchayat/app/home/fill_up_form_input.dart';
import 'package:egrampanchayat/app/home/home_controller.dart';
import 'package:egrampanchayat/utility/routes.dart';
import 'package:egrampanchayat/utility/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller Import
    final controller = Get.put(HomeController());

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        // resizeToAvoidBottomInset: false,
        backgroundColor: primary,
        body: SafeArea(
          child: Column(
            children: [
              // Title

              Padding(
                padding: EdgeInsets.only(
                  // top: Get.height / 18.57,
                  top: Get.height / 37.8,
                  bottom: Get.height / 31.5,
                ),
                child: Text(
                  'Fill-up Form',
                  style: TextStyle(
                    color: light,
                    fontFamily: 'krub',
                    fontWeight: FontWeight.w700,
                    fontSize: Get.height / 34.32,
                  ),
                ),
              ),

              // Input Details Box

              Expanded(
                child: Container(
                  padding: EdgeInsets.only(
                    left: Get.width / 18,
                    right: Get.width / 18,
                    top: Get.height / 37.8,
                  ),
                  width: Get.width,
                  decoration: BoxDecoration(
                      color: light,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(Get.height / 18.57),
                        topRight: Radius.circular(Get.height / 18.57),
                      )),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Form Input Details

                        FillUpFormInputWidget(),

                        // Save & Update Button

                        Obx(
                          () => Container(
                            width: double.infinity,
                            height: Get.height / 14.52,
                            child: ElevatedButton(
                              onPressed: () {
                                controller.saveUserData();
                              },
                              child: Text(
                                controller.historyId.value != null
                                    ? 'Update'
                                    : 'Save', // Dynamically change text
                                style: TextStyle(
                                  color: light,
                                  fontSize: Get.height / 47.25,
                                  fontFamily: "krub",
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      Get.height / 37.8,
                                    ),
                                  ),
                                  elevation: 0.0),
                            ),
                          ),
                        ),

                        // Last space added

                        SizedBox(
                          height: Get.height / 37.8,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Footer Tabs

              footerTabWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

// Footer Tab Widget Design

Widget footerTabWidget() {
  return Padding(
    padding: EdgeInsets.only(
      top: Get.height / 37.8,
      bottom: Get.height / 37.8,
      left: Get.width / 14.4,
      right: Get.width / 14.4,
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
                color: light,
                borderRadius: BorderRadius.circular(Get.height / 29.05),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    width: Get.height / 31.5,
                    'assets/images/home_icon.png',
                  ),
                  SizedBox(
                    width: Get.height / 75.6,
                  ),
                  Text(
                    'Home',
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
                    'assets/images/history_icon.png',
                  ),
                  SizedBox(
                    width: Get.height / 75.6,
                  ),
                  Text(
                    'History',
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
      ],
    ),
  );
}
