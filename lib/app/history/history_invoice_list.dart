import 'package:egrampanchayat/utility/model/delete_invoice_list_model.dart';
import 'package:egrampanchayat/utility/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HistoryInvoiceList extends StatelessWidget {
  const HistoryInvoiceList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Invoice List Box

        Container(
          margin: EdgeInsets.only(
            bottom: Get.height / 37.8,
          ),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xffF2E3F3),
            borderRadius: BorderRadius.circular(
              Get.height / 25.02,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Invoice Number

                  Expanded(
                    child: Text(
                      'Invoice No : 1234',
                      style: TextStyle(
                        fontFamily: 'krub',
                        fontSize: Get.height / 42,
                        color: dark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  // Edit & Delete Icon

                  Row(
                    children: [
                      // Edit Icon

                      GestureDetector(
                        onTap: () {},
                        child: Image.asset(
                            width: Get.height / 37.8,
                            'assets/images/edit_icon.png'),
                      ),

                      // Border Design

                      Container(
                        height: Get.height / 37.8,
                        margin: EdgeInsets.only(
                          left: Get.width / 45,
                          right: Get.width / 45,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1,
                            color: light.withOpacity(0.6),
                          ),
                        ),
                      ),

                      // Delete Icon

                      GestureDetector(
                        onTap: () {
                          deleteInvoiceListDialog();
                        },
                        child: Image.asset(
                            width: Get.height / 37.8,
                            'assets/images/delete_icon.png'),
                      ),
                    ],
                  )
                ],
              ),

              SizedBox(
                height: Get.height / 126,
              ),

              // Date & Time

              Row(
                children: [
                  // Icon

                  Image.asset(
                    width: Get.height / 37.8,
                    'assets/images/time_icon.png',
                  ),

                  SizedBox(
                    width: Get.height / 94.5,
                  ),

                  // Text

                  Text(
                    '10 Feb 2025',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 50.4,
                      color: dark,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: Get.height / 37.8,
              ),

              // Download Button

              Row(
                children: [
                  // Invoice Button

                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: Get.height / 16.32,
                        decoration: BoxDecoration(
                          color: light,
                          borderRadius:
                              BorderRadius.circular(Get.height / 47.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                width: Get.height / 37.8,
                                'assets/images/download_icon.png'),
                            SizedBox(
                              width: Get.height / 75.6,
                            ),
                            Text(
                              'Invoice',
                              style: TextStyle(
                                color: dark.withOpacity(0.5),
                                fontSize: Get.height / 47.25,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: Get.height / 63,
                  ),

                  // Receipt Button

                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: Get.height / 16.32,
                        decoration: BoxDecoration(
                          color: light,
                          borderRadius:
                              BorderRadius.circular(Get.height / 47.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                width: Get.height / 37.8,
                                'assets/images/download_icon.png'),
                            SizedBox(
                              width: Get.height / 75.6,
                            ),
                            Text(
                              'Receipt',
                              style: TextStyle(
                                color: dark.withOpacity(0.5),
                                fontSize: Get.height / 47.25,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Invoice List Box

        Container(
          margin: EdgeInsets.only(
            bottom: Get.height / 37.8,
          ),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xffEAEBDB),
            borderRadius: BorderRadius.circular(
              Get.height / 25.02,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Invoice Number

                  Expanded(
                    child: Text(
                      'Invoice No : 12345',
                      style: TextStyle(
                        fontFamily: 'krub',
                        fontSize: Get.height / 42,
                        color: dark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  // Edit & Delete Icon

                  Row(
                    children: [
                      // Edit Icon

                      GestureDetector(
                        onTap: () {},
                        child: Image.asset(
                            width: Get.height / 37.8,
                            'assets/images/edit_icon.png'),
                      ),

                      // Border Design

                      Container(
                        height: Get.height / 37.8,
                        margin: EdgeInsets.only(
                          left: Get.width / 45,
                          right: Get.width / 45,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1,
                            color: light.withOpacity(0.6),
                          ),
                        ),
                      ),

                      // Delete Icon

                      GestureDetector(
                        onTap: () {
                          deleteInvoiceListDialog();
                        },
                        child: Image.asset(
                            width: Get.height / 37.8,
                            'assets/images/delete_icon.png'),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: Get.height / 126,
              ),

              // Date & Time

              Row(
                children: [
                  Image.asset(
                    width: Get.height / 37.8,
                    'assets/images/time_icon.png',
                  ),
                  SizedBox(
                    width: Get.height / 94.5,
                  ),
                  Text(
                    '10 Feb 2025',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 50.4,
                      color: dark,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: Get.height / 37.8,
              ),

              // Download Button

              Row(
                children: [
                  // Invoice Button

                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: Get.height / 16.32,
                        decoration: BoxDecoration(
                          color: light,
                          borderRadius:
                              BorderRadius.circular(Get.height / 47.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                width: Get.height / 37.8,
                                'assets/images/download_icon.png'),
                            SizedBox(
                              width: Get.height / 75.6,
                            ),
                            Text(
                              'Invoice',
                              style: TextStyle(
                                color: dark.withOpacity(0.5),
                                fontSize: Get.height / 47.25,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: Get.height / 63,
                  ),

                  // Receipt Button

                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: Get.height / 16.32,
                        decoration: BoxDecoration(
                          color: light,
                          borderRadius:
                              BorderRadius.circular(Get.height / 47.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                width: Get.height / 37.8,
                                'assets/images/download_icon.png'),
                            SizedBox(
                              width: Get.height / 75.6,
                            ),
                            Text(
                              'Receipt',
                              style: TextStyle(
                                color: dark.withOpacity(0.5),
                                fontSize: Get.height / 47.25,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Invoice List Box

        Container(
          margin: EdgeInsets.only(
            bottom: Get.height / 37.8,
          ),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xffDFF3E3),
            borderRadius: BorderRadius.circular(
              Get.height / 25.02,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Invoice Number

                  Expanded(
                    child: Text(
                      'Invoice No : 12345',
                      style: TextStyle(
                        fontFamily: 'krub',
                        fontSize: Get.height / 42,
                        color: dark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  // Edit & Delete Icon

                  Row(
                    children: [
                      // Edit Icon

                      GestureDetector(
                        onTap: () {},
                        child: Image.asset(
                            width: Get.height / 37.8,
                            'assets/images/edit_icon.png'),
                      ),

                      // Border Design

                      Container(
                        height: Get.height / 37.8,
                        margin: EdgeInsets.only(
                          left: Get.width / 45,
                          right: Get.width / 45,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1,
                            color: light.withOpacity(0.6),
                          ),
                        ),
                      ),

                      // Delete Icon

                      GestureDetector(
                        onTap: () {
                          deleteInvoiceListDialog();
                        },
                        child: Image.asset(
                            width: Get.height / 37.8,
                            'assets/images/delete_icon.png'),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: Get.height / 126,
              ),

              // Date & Time

              Row(
                children: [
                  Image.asset(
                    width: Get.height / 37.8,
                    'assets/images/time_icon.png',
                  ),
                  SizedBox(
                    width: Get.height / 94.5,
                  ),
                  Text(
                    '10 Feb 2025',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 50.4,
                      color: dark,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: Get.height / 37.8,
              ),

              // Download Button

              Row(
                children: [
                  // Invoice Button

                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: Get.height / 16.32,
                        decoration: BoxDecoration(
                          color: light,
                          borderRadius:
                              BorderRadius.circular(Get.height / 47.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                width: Get.height / 37.8,
                                'assets/images/download_icon.png'),
                            SizedBox(
                              width: Get.height / 75.6,
                            ),
                            Text(
                              'Invoice',
                              style: TextStyle(
                                color: dark.withOpacity(0.5),
                                fontSize: Get.height / 47.25,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: Get.height / 63,
                  ),

                  // Receipt Button

                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: Get.height / 16.32,
                        decoration: BoxDecoration(
                          color: light,
                          borderRadius:
                              BorderRadius.circular(Get.height / 47.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                width: Get.height / 37.8,
                                'assets/images/download_icon.png'),
                            SizedBox(
                              width: Get.height / 75.6,
                            ),
                            Text(
                              'Receipt',
                              style: TextStyle(
                                color: dark.withOpacity(0.5),
                                fontSize: Get.height / 47.25,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Invoice List Box

        Container(
          margin: EdgeInsets.only(
            bottom: Get.height / 37.8,
          ),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xffE3F2FD),
            borderRadius: BorderRadius.circular(
              Get.height / 25.02,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Invoice Number

                  Expanded(
                    child: Text(
                      'Invoice No : 12345',
                      style: TextStyle(
                        fontFamily: 'krub',
                        fontSize: Get.height / 42,
                        color: dark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  // Edit & Delete Icon

                  Row(
                    children: [
                      // Edit Icon

                      GestureDetector(
                        onTap: () {},
                        child: Image.asset(
                            width: Get.height / 37.8,
                            'assets/images/edit_icon.png'),
                      ),

                      // Border Design

                      Container(
                        height: Get.height / 37.8,
                        margin: EdgeInsets.only(
                          left: Get.width / 45,
                          right: Get.width / 45,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1,
                            color: light.withOpacity(0.6),
                          ),
                        ),
                      ),

                      // Delete Icon

                      GestureDetector(
                        onTap: () {
                          deleteInvoiceListDialog();
                        },
                        child: Image.asset(
                            width: Get.height / 37.8,
                            'assets/images/delete_icon.png'),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: Get.height / 126,
              ),

              // Date & Time

              Row(
                children: [
                  Image.asset(
                    width: Get.height / 37.8,
                    'assets/images/time_icon.png',
                  ),
                  SizedBox(
                    width: Get.height / 94.5,
                  ),
                  Text(
                    '10 Feb 2025',
                    style: TextStyle(
                      fontFamily: 'krub',
                      fontSize: Get.height / 50.4,
                      color: dark,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: Get.height / 37.8,
              ),

              // Download Button

              Row(
                children: [
                  // Invoice Button

                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: Get.height / 16.32,
                        decoration: BoxDecoration(
                          color: light,
                          borderRadius:
                              BorderRadius.circular(Get.height / 47.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                width: Get.height / 37.8,
                                'assets/images/download_icon.png'),
                            SizedBox(
                              width: Get.height / 75.6,
                            ),
                            Text(
                              'Invoice',
                              style: TextStyle(
                                color: dark.withOpacity(0.5),
                                fontSize: Get.height / 47.25,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: Get.height / 63,
                  ),

                  // Receipt Button

                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: Get.height / 16.32,
                        decoration: BoxDecoration(
                          color: light,
                          borderRadius:
                              BorderRadius.circular(Get.height / 47.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                width: Get.height / 37.8,
                                'assets/images/download_icon.png'),
                            SizedBox(
                              width: Get.height / 75.6,
                            ),
                            Text(
                              'Receipt',
                              style: TextStyle(
                                color: dark.withOpacity(0.5),
                                fontSize: Get.height / 47.25,
                                fontFamily: 'krub',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
