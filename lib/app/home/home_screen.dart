import 'package:egrampanchayat/App/home/home_controller.dart';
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

    return Scaffold(
      backgroundColor: primary,
      body: Column(
        children: [
          // Title

          Padding(
            padding: EdgeInsets.only(
              top: Get.height / 18.57,
              bottom: Get.height / 31.5,
            ),
            child: Text(
              'Fill-up Form',
              style: TextStyle(
                color: light,
                fontFamily: 'krub',
                fontWeight: FontWeight.w700,
                fontSize: Get.height / 26.86,
              ),
            ),
          ),

          // Input Details Box

          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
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
                    //  Village (Gram Panchayat) Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Village (Gram Panchayat)',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter village name',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    //  Taluka Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Taluka',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter taluka name',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    //  District Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'District',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter district name',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    //  Description One Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description One',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter description Price',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    //  Description Two Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description Two',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter description Price',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    //  Description Three Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description Three',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter description Price',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    //  Description Four Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description Four',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter description Price',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    //  Cheque / Draft No Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cheque / Draft No',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter cheque or draft number',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    //  Bank Name Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bank Name',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: gray100,
                            borderRadius: BorderRadius.circular(
                              Get.height / 54,
                            ),
                          ),
                          margin: EdgeInsets.only(
                            top: Get.height / 75.6,
                          ),
                          width: double.infinity,
                          height: Get.height / 16.32,
                          child: TextField(
                            style: TextStyle(
                              textBaseline: TextBaseline.ideographic,
                              fontSize: Get.height / 50.4,
                              fontFamily: 'krub',
                              color: dark,
                              fontWeight: FontWeight.w500,
                            ),
                            cursorColor: primary,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                right: 15,
                                left: 15,
                              ),
                              border: InputBorder.none,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Get.height / 54,
                                ),
                                borderSide: BorderSide(
                                  color: primary,
                                ),
                              ),
                              hintText: 'Enter bank name',
                              hintStyle: TextStyle(
                                color: gray300,
                                fontFamily: 'krub',
                                fontSize: Get.height / 57.85,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    // Select Date Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Date',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),
                        Obx(
                          () => Container(
                            decoration: BoxDecoration(
                              color: gray100,
                              borderRadius: BorderRadius.circular(
                                Get.height / 54,
                              ),
                            ),
                            margin: EdgeInsets.only(
                              top: Get.height / 75.6,
                            ),
                            width: double.infinity,
                            height: Get.height / 16.32,
                            child: Center(
                              child: TextField(
                                readOnly: true,
                                onTap: () => controller.selectDate(context),
                                style: TextStyle(
                                  textBaseline: TextBaseline.ideographic,
                                  fontSize: Get.height / 50.4,
                                  fontFamily: 'krub',
                                  color: dark,
                                  fontWeight: FontWeight.w500,
                                ),
                                cursorColor: primary,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.only(
                                    top: Get.height / 75.6,
                                    bottom: Get.height / 75.6,
                                    right: 15,
                                    left: 15,
                                  ),
                                  border: InputBorder.none,
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      Get.height / 54,
                                    ),
                                    borderSide: BorderSide(
                                      color: primary,
                                    ),
                                  ),
                                  suffixIcon: Icon(
                                    Icons.calendar_month_outlined,
                                    size: Get.height / 42,
                                    color: gray300,
                                  ),
                                  hintText: 'Select date',
                                  hintStyle: TextStyle(
                                    color: gray300,
                                    fontFamily: 'krub',
                                    fontSize: Get.height / 57.85,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                controller: TextEditingController(
                                    text: controller.formattedDate.value),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height / 37.8,
                    ),

                    // Save & Update Button

                    Container(
                      width: double.infinity,
                      height: Get.height / 14.52,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text(
                          'Save',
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
          ),
        ],
      ),
    );
  }
}
