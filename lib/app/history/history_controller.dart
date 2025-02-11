import 'dart:convert';
import 'package:egrampanchayat/utility/common_rest_api.dart';
import 'package:egrampanchayat/utility/environment.dart';
import 'package:egrampanchayat/utility/theme.dart';
import 'package:egrampanchayat/utility/toaster_message.dart';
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
  RxBool isLoadingPagination = false.obs;

  // Pagination Variable
  int currentPage = 1;

  // Count Variable
  RxInt getTotalCountInvoiceList = 0.obs;

  ScrollController scrollController = ScrollController();

  List<Color> colorList = [
    Color(0xffF2E3F3),
    Color(0xffEAEBDB),
    Color(0xffDFF3E3),
    Color(0xffE3F2FD),
    Color(0xffFDE2E4),
    Color(0xffFFF3CD),
    Color(0xffDFF6FF),
    Color(0xffE9D8FD),
  ];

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

  // Life cycle Method

  @override
  void onInit() {
    super.onInit();

    scrollController.addListener(_scrollListner);

    getOrderListDataLatest();
  }

  // History Invoice List Latest Data API Function

  Future<void> getOrderListDataLatest() async {
    isLoading.value = true;

    try {
      var params = Map<String, dynamic>();

      params['sort_coloumn'] = 'id';
      params['page'] = '1';
      params['limit_per_page'] = '5';

      // API Calling

      final response =
          await ApiServices.postPublicSingle(Environment.invoiceList, params);

      // Response Save For API

      final responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        // get count
        getTotalCountInvoiceList.value = responseData['data']['total'];

        // API Data Save Variable
        List<dynamic> getInvoiceDataList = responseData['data']['data'] ?? [];

        if (getInvoiceDataList.isNotEmpty) {
          historyList.value = getInvoiceDataList;
        }

        // Loader
        isLoading.value = false;
      } else {
        // Loader
        isLoading.value = false;

        historyList.value = [];

        // Toaster Message
        toasterMessage(responseData['message'], error);
      }
    } catch (e) {
      // Loader
      isLoading.value = false;

      historyList.value = [];
    }
  }

  // History Invoice List Pagination Data API Function

  Future<void> getInvoiceDataListPagination() async {
    if (Get.isSnackbarOpen || isLoadingPagination.value) return;

    isLoadingPagination.value = true;

    currentPage++;

    if (historyList.length < getTotalCountInvoiceList.value) {
      try {
        var params = Map<String, dynamic>();

        params['limit_per_page'] = '5';
        params['sort_coloumn'] = 'id';
        params['page'] = currentPage.toString();

        // API Calling

        final response =
            await ApiServices.postPublicSingle(Environment.invoiceList, params);

        // Response Save For API

        final responseData = jsonDecode(response.body) as Map<String, dynamic>;
        if (response.statusCode == 200 && responseData['status'] == 'success') {
          // API Data Save Variable
          List<dynamic> getInvoiceDataList = responseData['data']['data'] ?? [];

          if (getInvoiceDataList.isNotEmpty) {
            // Add fetch data in list
            historyList.addAll(getInvoiceDataList);
          }

          // Loader
          isLoadingPagination.value = false;
        } else {
          // Loader
          isLoadingPagination.value = false;

          // Toaster Message
          toasterMessage(responseData['message'], error);
        }
      } catch (e) {
        // Loader
        isLoadingPagination.value = false;
      }
    } else {
      isLoadingPagination.value = false;
    }
  }

  // Pagination Scroll Function

  void _scrollListner() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      // Invoice Data List Pagination Function
      getInvoiceDataListPagination();
    }
  }

  // Invoice List Data API Function (Only Delete Time)

  Future<void> deleteInvoiceListData() async {
    try {
      var params = {
        'sort_coloumn': 'id',
        'page': '1',
        'limit_per_page': '5',
      };

      // API Calling
      final response =
          await ApiServices.postPublicSingle(Environment.invoiceList, params);

      // Response Save For API
      final responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        // Handle both single and multiple data scenarios
        List<dynamic> getInvoiceDataList = responseData['data'] is List
            ? responseData['data']
            : responseData['data']['data'] ?? [];

        // Clear the historyList if the API returns an empty data list
        if (getInvoiceDataList.isEmpty) {
          historyList.clear();
        } else {
          historyList.value = getInvoiceDataList;
        }

        isLoading.value = false;
      } else {
        isLoading.value = false;
      }
    } catch (e) {
      isLoading.value = false;
    }
  }

  // =============== Action API Start ==================

  // Delete API Function Invoice Data

  Future<void> deleteInvoiceData(String saveId) async {
    if (Get.isSnackbarOpen) {
      return;
    } else {
      // Loader
      appProgressBarIndicator();

      try {
        // Value Pass for Param
        var params = <String, dynamic>{};
        params['status_update'] = 'DELETE';
        params['checkbox_val'] = saveId;

        // Fetch the Sent data
        final response =
            await ApiServices.postPublicSingle(Environment.invoiceList, params);

        // Response Save For API
        var responseData = jsonDecode(response.body) as Map<String, dynamic>;

        if (response.statusCode == 200 && responseData['status'] == 'success') {
          Get.back();

          // Toaster Message
          toasterMessage(responseData['message'], success);
        } else {
          Get.back();

          // Toaster Message
          toasterMessage(responseData['message'], error);
        }
      } catch (e) {
        Get.back();
      }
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

  @override
  void onClose() {
    super.onClose();
    scrollController.dispose();
  }
}
