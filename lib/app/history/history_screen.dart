import 'package:egrampanchayat/app/history/history_search_bottomsheet.dart';
import 'package:egrampanchayat/utility/model/delete_invoice_list_model.dart';
import 'package:egrampanchayat/utility/routes.dart';
import 'package:egrampanchayat/utility/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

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

                // Title

                Text(
                  'History',
                  style: TextStyle(
                    color: light,
                    fontFamily: 'krub',
                    fontWeight: FontWeight.w700,
                    fontSize: Get.height / 26.86,
                  ),
                ),

                // Filter Search Icon

                GestureDetector(
                  onTap: () {
                    Get.bottomSheet(HistorySearchBottomSheet());
                  },
                  child: Container(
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
                ),
              ],
            ),
          ),

          // History List Box

          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: Get.height / 75.6,
              ),
              width: Get.width,
              decoration: BoxDecoration(
                color: light,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    Get.height / 18.57,
                  ),
                  topRight: Radius.circular(
                    Get.height / 18.57,
                  ),
                ),
              ),
              child: ListView(
                children: [
                  // Invoice List Design

                  invoiceListBox(),
                ],
              ),
            ),
          ),

          // Footer Tabs

          footerTabWidget(),
        ],
      ),
    );
  }
}

// Invoice List Box Widget

Widget invoiceListBox() {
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
                        left: 8,
                        right: 8,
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
                        borderRadius: BorderRadius.circular(Get.height / 47.25),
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
                        borderRadius: BorderRadius.circular(Get.height / 47.25),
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
                        left: 8,
                        right: 8,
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
                        borderRadius: BorderRadius.circular(Get.height / 47.25),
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
                        borderRadius: BorderRadius.circular(Get.height / 47.25),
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
                        left: 8,
                        right: 8,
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
                        borderRadius: BorderRadius.circular(Get.height / 47.25),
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
                        borderRadius: BorderRadius.circular(Get.height / 47.25),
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
                        left: 8,
                        right: 8,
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
                        borderRadius: BorderRadius.circular(Get.height / 47.25),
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
                        borderRadius: BorderRadius.circular(Get.height / 47.25),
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

// Footer Tab Widget Design

Widget footerTabWidget() {
  return Padding(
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
  );
}

// No Data Found Widget

Widget noDataFoundWidget() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(
        'Currently Empty',
        style: TextStyle(
          color: dark,
          fontSize: Get.height / 34.32,
          fontFamily: 'krub',
          fontWeight: FontWeight.w700,
        ),
        textAlign: TextAlign.center,
      ),
      SizedBox(
        height: 15,
      ),
      Text(
        'No history data available for E-Gram Panchayat. Stay tuned for updates on its evolution, governance, digital transformation, and rural development initiatives.',
        style: TextStyle(
          color: dark.withOpacity(0.5),
          fontSize: Get.height / 54,
          fontFamily: 'krub',
          fontWeight: FontWeight.w400,
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );
}

// Invoice List Shimmer Widget Design

Widget invoiceListShimmerWidget() {
  return Column(
    children: List.generate(7, (index) {
      return Column(
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey[300],
              ),
            ),
          ),
          SizedBox(
            height: 15,
          ),
        ],
      );
    }),
  );
}
