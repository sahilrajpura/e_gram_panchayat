import 'package:egrampanchayat/utility/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

// Toaster Message

toasterMessage(String message, Color color) {
  Get.showSnackbar(
    GetSnackBar(
      backgroundColor: color,
      margin: EdgeInsets.all(
        Get.width / 36,
      ),
      snackPosition: SnackPosition.TOP,
      borderRadius: 10,
      message: message,
      duration: Duration(seconds: 3),
    ),
  );
}

// Circular Progress Indicator Loader

appProgressBarIndicator() {
  Get.dialog(
    Stack(
      children: [
        Container(
          color: Colors.transparent,
        ),
        Center(
          child: LoadingAnimationWidget.inkDrop(
            color: primary,
            size: Get.width / 6,
          ),
        )
      ],
    ),
    barrierDismissible: false,
  );
}
