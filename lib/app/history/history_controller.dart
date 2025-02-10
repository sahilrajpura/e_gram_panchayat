import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HistoryController extends GetxController {
  // Date Picker Variable
  var selectedDate = DateTime.now().obs;
  RxString formattedDate = ''.obs;

  // Download Invoice & Receipt Variable
  RxBool isDownloadingInvoice = false.obs;
  RxBool isDownloadingReceipt = false.obs;

  // History List Variable
  RxList<dynamic> historyList = [].obs;
  RxBool isLoading = false.obs;

  // Select Date Function
  void selectDate(BuildContext context) async {
    try {
      DateTime today = DateTime.now();
      DateTime lastDate = DateTime(today.year, today.month, today.day);

      // Ensure initialDate is not after lastDate
      DateTime initialDate =
          selectedDate.value.isAfter(lastDate) ? lastDate : selectedDate.value;

      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initialDate,
        firstDate: DateTime(1990),
        lastDate: lastDate,
      );

      if (picked != null && picked != selectedDate.value) {
        selectedDate.value = picked;
        formattedDate.value = DateFormat('dd-MM-yyyy').format(picked);
        formattedDate.value = DateFormat('MM-dd-yyyy').format(picked);
      }
    } catch (e) {
      print(e);
    }
  }

  // Download Invoice Function

  void downloadInvoice() async {
    isDownloadingInvoice.value = true;

    // Simulate a download process
    await Future.delayed(const Duration(seconds: 2));

    isDownloadingInvoice.value = false;
  }

  // Download Receipt Function

  void downloadReceipt() async {
    isDownloadingReceipt.value = true;

    // Simulate a download process
    await Future.delayed(const Duration(seconds: 2));

    isDownloadingReceipt.value = false;
  }
}
