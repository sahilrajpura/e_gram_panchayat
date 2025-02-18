import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:egrampanchayat/utility/common_rest_api.dart';
import 'package:egrampanchayat/utility/environment.dart';
import 'package:egrampanchayat/utility/theme.dart';
import 'package:egrampanchayat/utility/toaster_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class HistoryController extends GetxController {
  // Date Picker Variable
  var selectedDate = DateTime.now().obs;
  RxString formattedDate = ''.obs;
  RxString dateToSendToApi = ''.obs;

  // Input Controllers
  TextEditingController invoiceNo = TextEditingController();

  // Download Invoice & Receipt Variable
  RxBool isDownloadingInvoice = false.obs;
  RxBool isDownloadingReceipt = false.obs;

  // History List Variable
  RxList<dynamic> historyList = [].obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingPagination = false.obs;

  // Save Input Data Variable
  var invoiceNoSaveData = '';
  var invoiceDateSaveData = '';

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
        formattedDate.value = DateFormat('dd-MM-yyyy').format(picked);
        dateToSendToApi.value = DateFormat('yyyy-MM-dd').format(picked);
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
      params['limit_per_page'] = '25';
      params['search_filed'] = dateToSendToApi.value;
      params['invoice_number'] = invoiceNo.text;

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

        // Save Data Input
        invoiceNoSaveData = invoiceNo.text;
        invoiceDateSaveData = dateToSendToApi.value;

        // Clear Data Input Value
        invoiceNo.clear();
        formattedDate.value = '';

        // Loader
        isLoading.value = false;
      } else {
        // Loader
        isLoading.value = false;

        historyList.value = [];

        // Clear Data Input Value
        invoiceNo.clear();
        formattedDate.value = '';

        // Toaster Message
        toasterMessage(responseData['message'], error);
      }
    } catch (e) {
      // Loader
      isLoading.value = false;

      // Clear Data Input Value
      invoiceNo.clear();
      formattedDate.value = '';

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

        params['limit_per_page'] = '25';
        params['sort_coloumn'] = 'id';
        params['page'] = currentPage.toString();
        params['search_filed'] = invoiceDateSaveData;
        params['invoice_number'] = invoiceNoSaveData;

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
        'limit_per_page': '25',
        'search_filed': invoiceDateSaveData,
        'invoice_number': invoiceNoSaveData,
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

  // void downloadInvoice(String invoiceId) async {
  //   if (Get.isSnackbarOpen) {
  //     return;
  //   } else {
  //     // Loader
  //     appProgressBarIndicator();

  //     if (!await requestStoragePermission()) {
  //       isDownloadingInvoice.value = false;
  //       Get.snackbar('Permission Denied', 'Storage permission is required.');
  //       return;
  //     }

  //     final url = Environment.invoiceDownload;

  //     try {
  //       final headers = {'Content-Type': 'application/json'};
  //       final response = await http.post(
  //         Uri.parse(url),
  //         headers: headers,
  //         body: jsonEncode({'invoice_id': invoiceId}),
  //       );

  //       if (response.statusCode == 200) {
  //         Uint8List bytes = response.bodyBytes;
  //         Directory directory = Directory('/storage/emulated/0/Download');
  //         final filePath = '${directory.path}/invoice_$invoiceId.pdf';

  //         File file = File(filePath);
  //         await file.writeAsBytes(bytes);
  //         Get.back();
  //         toasterMessage('Success, Invoice saved to Downloads.', success);
  //       } else {
  //         Get.back();
  //         throw Exception('Failed to download invoice');
  //       }
  //     } catch (e) {
  //       print(e.toString());
  //       Get.back();
  //     }
  //   }
  // }

  // void downloadInvoice(String invoiceId) async {
  //   if (Get.isSnackbarOpen) {
  //     return;
  //   } else {
  //     // Loader
  //     appProgressBarIndicator();

  //     final url = Environment.invoiceDownload;

  //     try {
  //       final headers = {
  //         'Content-Type': 'application/json',
  //       };

  //       final response = await http.post(
  //         Uri.parse(url),
  //         headers: headers,
  //         body: jsonEncode({'invoice_id': invoiceId}),
  //       );

  //       if (response.statusCode == 200) {
  //         Uint8List bytes = response.bodyBytes;
  //         final directory = await getApplicationDocumentsDirectory();
  //         final filePath = '${directory.path}/invoice_$invoiceId.pdf';

  //         File file = File(filePath);
  //         await file.writeAsBytes(bytes);

  //         Get.back();

  //         await OpenFile.open(filePath);
  //       } else {
  //         Get.back();
  //         // throw Exception('Failed to download invoice');

  //         toasterMessage('Failed to download invoice', error);
  //       }
  //     } catch (e) {
  //       print(e.toString());
  //     }
  //   }
  // }

  void downloadInvoice(String invoiceId) async {
    if (Get.isSnackbarOpen) {
      return;
    } else {
      // Loader
      appProgressBarIndicator();

      final url = Environment.invoiceDownload;

      try {
        final headers = {
          'Content-Type': 'application/json',
        };

        final response = await http.post(
          Uri.parse(url),
          headers: headers,
          body: jsonEncode({'invoice_id': invoiceId}),
        );

        if (response.statusCode == 200) {
          Uint8List bytes = response.bodyBytes;
          final directory = await getApplicationDocumentsDirectory();

          // Generate timestamp-based filename
          final filePath =
              '${directory.path}/invoice_${invoiceId}_${DateTime.now().millisecondsSinceEpoch}.pdf';

          File file = File(filePath);
          await file.writeAsBytes(bytes);

          Get.back();

          await OpenFile.open(filePath);
        } else {
          Get.back();
          toasterMessage('Failed to download invoice', error);
        }
      } catch (e) {
        Get.back();
        print(e.toString());
      }
    }
  }

  // Download Receipt Function

  // void downloadReceipt(String receiptId) async {
  //   if (Get.isSnackbarOpen) {
  //     return;
  //   } else {
  //     // Loader
  //     appProgressBarIndicator();

  //     if (!await requestStoragePermission()) {
  //       isDownloadingReceipt.value = false;
  //       Get.snackbar('Permission Denied', 'Storage permission is required.');
  //       return;
  //     }

  //     final url = Environment.receiptDownload;

  //     try {
  //       final headers = {'Content-Type': 'application/json'};
  //       final response = await http.post(
  //         Uri.parse(url),
  //         headers: headers,
  //         body: jsonEncode({'recipe_id': receiptId}),
  //       );

  //       if (response.statusCode == 200) {
  //         Uint8List bytes = response.bodyBytes;
  //         Directory directory = Directory('/storage/emulated/0/Download');
  //         final filePath = '${directory.path}/receipt_$receiptId.pdf';

  //         File file = File(filePath);
  //         await file.writeAsBytes(bytes);
  //         Get.back();
  //         toasterMessage('Success, Receipt saved to Downloads.', success);
  //       } else {
  //         Get.back();
  //         throw Exception('Failed to download receipt');
  //       }
  //     } catch (e) {
  //       print(e.toString());
  //       Get.back();
  //     }
  //   }
  // }

  void downloadReceipt(String receiptId) async {
    if (Get.isSnackbarOpen) {
      return;
    } else {
      // Loader
      appProgressBarIndicator();

      final url = Environment.receiptDownload;

      try {
        final headers = {
          'Content-Type': 'application/json',
        };

        final response = await http.post(
          Uri.parse(url),
          headers: headers,
          body: jsonEncode({'receipt_id': receiptId}),
        );

        if (response.statusCode == 200) {
          Uint8List bytes = response.bodyBytes;
          final directory = await getApplicationDocumentsDirectory();
          // final filePath = '${directory.path}/receipt_$receiptId.pdf';
          // Generate timestamp-based filename
          final filePath =
              '${directory.path}/receipt_${receiptId}_${DateTime.now().millisecondsSinceEpoch}.pdf';

          File file = File(filePath);
          await file.writeAsBytes(bytes);

          Get.back();

          await OpenFile.open(filePath);
        } else {
          Get.back();

          toasterMessage('Failed to download receipt', error);
        }
      } catch (e) {
        print(e.toString());
      }
    }
  }

  // Permission Save File Function

  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      if (await Permission.manageExternalStorage.isGranted) {
        return true;
      }

      var status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    } else {
      return true; // No special permissions needed for iOS
    }
  }

  // Reset Value for BottomSheet

  void resetSearchValue() {
    invoiceNo.clear();
    formattedDate.value = '';
  }

  @override
  void onClose() {
    super.onClose();
    scrollController.dispose();
  }
}
