import 'package:egrampanchayat/utility/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void deleteInvoiceListDialog({required Function onOkTap}) {
  Get.dialog(
    SimpleDialog(
      backgroundColor: light,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Get.height / 47.25),
      ),
      children: [
        // Image Icon

        Image.asset(
          width: Get.height / 14.52,
          height: Get.height / 14.52,
          'assets/images/trash_icon.png',
        ),

        SizedBox(
          height: Get.height / 50.4,
        ),

        // Title

        Text(
          'Confirm Delete?',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'krub',
            color: error,
            fontWeight: FontWeight.w600,
            fontSize: Get.height / 47.5,
          ),
        ),

        SizedBox(
          height: Get.height / 75.6,
        ),

        // Description

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Are you sure you want to delete this record? This action cannot be undone.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'krub',
              color: gray300,
              fontWeight: FontWeight.w400,
              fontSize: Get.height / 54,
            ),
          ),
        ),

        SizedBox(
          height: Get.height / 42,
        ),

        // Cancel Button

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 20),
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: Get.width / 24),
                    decoration: BoxDecoration(
                      color: gray100,
                      borderRadius: BorderRadius.circular(Get.width / 22.5),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: Get.height / 47.25,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'krub',
                        color: dark,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),

            VerticalDivider(
              width: Get.height / 75.6,
            ),

            // Delete Button

            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: Get.width / 18,
                ),
                child: GestureDetector(
                  onTap: () async {
                    Get.back();
                    await onOkTap();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: Get.width / 24),
                    decoration: BoxDecoration(
                      color: primary,
                      borderRadius: BorderRadius.circular(Get.height / 47.25),
                    ),
                    child: Text(
                      'Delete',
                      style: TextStyle(
                        fontSize: Get.height / 47.25,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'krub',
                        color: light,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ],
        )
      ],
    ),
    barrierDismissible: false, // Prevent back button from dismissing
  );
}
