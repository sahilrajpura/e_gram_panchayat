import 'package:egrampanchayat/app/home/home_controller.dart';
import 'package:egrampanchayat/utility/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class FillUpFormInputWidget extends StatelessWidget {
  const FillUpFormInputWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller Import
    final controller = Get.put(HomeController());

    return Column(
      children: [
        //  Village (Gram Panchayat) Input Field

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Text

            Text(
              'Village (Gram Panchayat)',
              style: TextStyle(
                fontFamily: 'krub',
                fontSize: Get.height / 54,
                fontWeight: FontWeight.w500,
                color: dark,
              ),
            ),

            // Input Design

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
              // height: Get.height / 16.32,
              child: TextField(
                controller: controller.village,
                onChanged: (value) {
                  controller.validateVillage(value);
                },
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
                    right: Get.width / 24,
                    left: Get.width / 24,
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

            Obx(
              () => controller.villageError.value == ''
                  ? SizedBox(
                      height: 0,
                    )
                  : Padding(
                      padding: EdgeInsets.only(top: Get.height / 252),
                      child: Text(
                        controller.villageError.value,
                        style: TextStyle(
                          color: error,
                          fontFamily: 'krub',
                          fontSize: Get.height / 63,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
            ),
            Obx(
              () => controller.villageError.value == ''
                  ? SizedBox(
                      height: Get.height / 37.8,
                    )
                  : SizedBox(
                      height: Get.height / 75.6,
                    ),
            ),
          ],
        ),

        //  Taluka Input Field

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Text

            Text(
              'Taluka',
              style: TextStyle(
                fontFamily: 'krub',
                fontSize: Get.height / 54,
                fontWeight: FontWeight.w500,
                color: dark,
              ),
            ),

            // Input Design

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
              // height: Get.height / 16.32,
              child: TextField(
                controller: controller.taluka,
                onChanged: (value) {
                  controller.validateTaluka(value);
                },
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
                    right: Get.width / 24,
                    left: Get.width / 24,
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

            Obx(
              () => controller.talukaError.value == ''
                  ? SizedBox(
                      height: 0,
                    )
                  : Padding(
                      padding: EdgeInsets.only(top: Get.height / 252),
                      child: Text(
                        controller.talukaError.value,
                        style: TextStyle(
                          color: error,
                          fontFamily: 'krub',
                          fontSize: Get.height / 63,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
            ),
            Obx(
              () => controller.talukaError.value == ''
                  ? SizedBox(
                      height: Get.height / 37.8,
                    )
                  : SizedBox(
                      height: Get.height / 75.6,
                    ),
            ),
          ],
        ),

        //  District Input Field

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text Title

            Text(
              'District',
              style: TextStyle(
                fontFamily: 'krub',
                fontSize: Get.height / 54,
                fontWeight: FontWeight.w500,
                color: dark,
              ),
            ),

            // Input Design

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
              // height: Get.height / 16.32,
              child: TextField(
                controller: controller.district,
                onChanged: (value) {
                  controller.validateDistrict(value);
                },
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
                    right: Get.width / 24,
                    left: Get.width / 24,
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

            Obx(
              () => controller.districtError.value == ''
                  ? SizedBox(
                      height: 0,
                    )
                  : Padding(
                      padding: EdgeInsets.only(top: Get.height / 252),
                      child: Text(
                        controller.districtError.value,
                        style: TextStyle(
                          color: error,
                          fontFamily: 'krub',
                          fontSize: Get.height / 63,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
            ),
            Obx(
              () => controller.districtError.value == ''
                  ? SizedBox(
                      height: Get.height / 37.8,
                    )
                  : SizedBox(
                      height: Get.height / 75.6,
                    ),
            ),
          ],
        ),

        //  Description One Input Field

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Text

            Text(
              'Description One',
              style: TextStyle(
                fontFamily: 'krub',
                fontSize: Get.height / 54,
                fontWeight: FontWeight.w500,
                color: dark,
              ),
            ),

            // Input Design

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
              // height: Get.height / 16.32,
              child: TextField(
                keyboardType: TextInputType.phone, // Set keyboard to phone type
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                      RegExp(r'^\+?[0-9]*-?[0-9]*$')),
                  // Allow '+' at the start, numbers, and an optional '-'
                ],
                controller: controller.decOne,
                onChanged: (value) {
                  controller.validateDecOne(value);
                },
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
                    right: Get.width / 24,
                    left: Get.width / 24,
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

            Obx(
              () => controller.decOneError.value == ''
                  ? SizedBox(
                      height: 0,
                    )
                  : Padding(
                      padding: EdgeInsets.only(top: Get.height / 252),
                      child: Text(
                        controller.decOneError.value,
                        style: TextStyle(
                          color: error,
                          fontFamily: 'krub',
                          fontSize: Get.height / 63,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
            ),
            Obx(
              () => controller.decOneError.value == ''
                  ? SizedBox(
                      height: Get.height / 37.8,
                    )
                  : SizedBox(
                      height: Get.height / 75.6,
                    ),
            ),
          ],
        ),

        //  Description Two Input Field

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Text

            Text(
              'Description Two',
              style: TextStyle(
                fontFamily: 'krub',
                fontSize: Get.height / 54,
                fontWeight: FontWeight.w500,
                color: dark,
              ),
            ),

            // Input Design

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
              // height: Get.height / 16.32,
              child: TextField(
                keyboardType: TextInputType.phone, // Set keyboard to phone type
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                      RegExp(r'^\+?[0-9]*-?[0-9]*$')),
                  // Allow '+' at the start, numbers, and an optional '-'
                ],
                controller: controller.decTwo,
                onChanged: (value) {
                  controller.validateDecTwo(value);
                },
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
                    right: Get.width / 24,
                    left: Get.width / 24,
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

            Obx(
              () => controller.decTwoError.value == ''
                  ? SizedBox(
                      height: 0,
                    )
                  : Padding(
                      padding: EdgeInsets.only(top: Get.height / 252),
                      child: Text(
                        controller.decTwoError.value,
                        style: TextStyle(
                          color: error,
                          fontFamily: 'krub',
                          fontSize: Get.height / 63,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
            ),
            Obx(
              () => controller.decTwoError.value == ''
                  ? SizedBox(
                      height: Get.height / 37.8,
                    )
                  : SizedBox(
                      height: Get.height / 75.6,
                    ),
            ),
          ],
        ),

        //  Description Three Input Field

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Text

            Text(
              'Description Three',
              style: TextStyle(
                fontFamily: 'krub',
                fontSize: Get.height / 54,
                fontWeight: FontWeight.w500,
                color: dark,
              ),
            ),

            // Input Design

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
              // height: Get.height / 16.32,
              child: TextField(
                keyboardType: TextInputType.phone, // Set keyboard to phone type
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                      RegExp(r'^\+?[0-9]*-?[0-9]*$')),
                  // Allow '+' at the start, numbers, and an optional '-'
                ],
                controller: controller.decThree,
                onChanged: (value) {
                  controller.validateDecThree(value);
                },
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
                    right: Get.width / 24,
                    left: Get.width / 24,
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

            Obx(
              () => controller.decThreeError.value == ''
                  ? SizedBox(
                      height: 0,
                    )
                  : Padding(
                      padding: EdgeInsets.only(top: Get.height / 252),
                      child: Text(
                        controller.decThreeError.value,
                        style: TextStyle(
                          color: error,
                          fontFamily: 'krub',
                          fontSize: Get.height / 63,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
            ),
            Obx(
              () => controller.decThreeError.value == ''
                  ? SizedBox(
                      height: Get.height / 37.8,
                    )
                  : SizedBox(
                      height: Get.height / 75.6,
                    ),
            ),
          ],
        ),

        //  Description Four Input Field

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Text

            Text(
              'Description Four',
              style: TextStyle(
                fontFamily: 'krub',
                fontSize: Get.height / 54,
                fontWeight: FontWeight.w500,
                color: dark,
              ),
            ),

            // Input Design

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
              // height: Get.height / 16.32,
              child: TextField(
                keyboardType: TextInputType.phone, // Set keyboard to phone type
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                      RegExp(r'^\+?[0-9]*-?[0-9]*$')),
                  // Allow '+' at the start, numbers, and an optional '-'
                ],
                controller: controller.decFour,
                onChanged: (value) {
                  controller.validateDecFour(value);
                },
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
                    right: Get.width / 24,
                    left: Get.width / 24,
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

            Obx(
              () => controller.decFourError.value == ''
                  ? SizedBox(
                      height: 0,
                    )
                  : Padding(
                      padding: EdgeInsets.only(top: Get.height / 252),
                      child: Text(
                        controller.decFourError.value,
                        style: TextStyle(
                          color: error,
                          fontFamily: 'krub',
                          fontSize: Get.height / 63,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
            ),
            Obx(
              () => controller.decFourError.value == ''
                  ? SizedBox(
                      height: Get.height / 37.8,
                    )
                  : SizedBox(
                      height: Get.height / 75.6,
                    ),
            ),
          ],
        ),

        // CheckBox Design

        Row(
          children: [
            // Cash Checkbox

            Row(
              children: [
                Obx(
                  () => GestureDetector(
                    onTap: () {
                      if (!controller.cashCheckbox.value) {
                        controller.cashCheckbox.value = true;
                        controller.chequeCheckbox.value = false;
                      }
                    },
                    child: Container(
                      width: Get.height / 42,
                      height: Get.height / 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Get.height / 151.2),
                        border: Border.all(
                          color: controller.cashCheckbox.value
                              ? Colors.transparent
                              : gray200,
                          width: controller.cashCheckbox.value ? 0 : 2,
                        ),
                        color: controller.cashCheckbox.value
                            ? primary
                            : Colors.transparent,
                      ),
                      child: controller.cashCheckbox.value
                          ? Icon(
                              Icons.check,
                              size: Get.height / 47.25,
                              color: Colors.white,
                            )
                          : SizedBox(),
                    ),
                  ),
                ),

                SizedBox(
                  width: Get.height / 151.2,
                ),

                // Text Title

                GestureDetector(
                  onTap: () {
                    if (!controller.cashCheckbox.value) {
                      controller.cashCheckbox.value = true;
                      controller.chequeCheckbox.value = false;
                    }
                  },
                  child: Text(
                    'Cash',
                    style: TextStyle(
                      fontSize: Get.height / 54,
                      fontFamily: "krub",
                      fontWeight: FontWeight.w500,
                      color: primary,
                    ),
                  ),
                ),

                SizedBox(
                  width: Get.height / 75.6,
                ),
              ],
            ),

            SizedBox(
              width: Get.height / 75.6,
            ),

            // Cheque Checkbox

            Row(
              children: [
                Obx(
                  () => GestureDetector(
                    onTap: () {
                      if (!controller.chequeCheckbox.value) {
                        controller.chequeCheckbox.value = true;
                        controller.cashCheckbox.value = false;
                      }
                    },
                    child: Container(
                      width: Get.height / 42,
                      height: Get.height / 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Get.height / 151.2),
                        border: Border.all(
                          color: controller.chequeCheckbox.value
                              ? Colors.transparent
                              : gray200,
                          width: controller.chequeCheckbox.value ? 0 : 2,
                        ),
                        color: controller.chequeCheckbox.value
                            ? primary
                            : Colors.transparent,
                      ),
                      child: controller.chequeCheckbox.value
                          ? Icon(
                              Icons.check,
                              size: Get.height / 47.25,
                              color: Colors.white,
                            )
                          : SizedBox(),
                    ),
                  ),
                ),

                SizedBox(
                  width: Get.height / 151.2,
                ),

                // Text Title

                GestureDetector(
                  onTap: () {
                    if (!controller.chequeCheckbox.value) {
                      controller.chequeCheckbox.value = true;
                      controller.cashCheckbox.value = false;
                    }
                  },
                  child: Text(
                    'Cheque',
                    style: TextStyle(
                      fontSize: Get.height / 54,
                      fontFamily: "krub",
                      fontWeight: FontWeight.w500,
                      color: primary,
                    ),
                  ),
                ),

                SizedBox(
                  width: Get.height / 75.6,
                ),
              ],
            ),
          ],
        ),

        Obx(
          () => SizedBox(
            height:
                controller.cashCheckbox.value == true ? 0 : Get.height / 37.8,
          ),
        ),

        // Cheque Checkbox True Hide & Show Cheque / Draft No & Bank Name & Select Date Input Field

        Obx(
          () => controller.chequeCheckbox.value == true
              ? Column(
                  children: [
                    //  Cheque / Draft No Input Field

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title Text

                        Text(
                          'Cheque / Draft No',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: Get.height / 54,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),

                        // Input Design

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
                          // height: Get.height / 16.32,
                          child: TextField(
                            keyboardType: TextInputType
                                .phone, // Set keyboard to phone type
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'^\+?[0-9]*-?[0-9]*$')),
                              // Allow '+' at the start, numbers, and an optional '-'
                            ],
                            controller: controller.chequeNo,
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
                                right: Get.width / 24,
                                left: Get.width / 24,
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
                        // Title Text

                        Text(
                          'Bank Name',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: Get.height / 54,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),

                        // Input Design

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
                          // height: Get.height / 16.32,
                          child: TextField(
                            controller: controller.bankName,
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
                                right: Get.width / 24,
                                left: Get.width / 24,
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
                        // Title Text

                        Text(
                          'Date',
                          style: TextStyle(
                            fontFamily: 'krub',
                            fontSize: Get.height / 54,
                            fontWeight: FontWeight.w500,
                            color: dark,
                          ),
                        ),

                        // Input Design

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
                            // height: Get.height / 16.32,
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
                                  // bottom: Get.height / 75.6,
                                  right: Get.width / 24,
                                  left: Get.width / 24,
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
                      ],
                    ),
                  ],
                )
              : SizedBox(),
        ),

        SizedBox(
          height: Get.height / 37.8,
        ),
      ],
    );
  }
}
