import 'dart:convert';

import 'package:egrampanchayat/utility/common_rest_api.dart';
import 'package:egrampanchayat/utility/environment.dart';
import 'package:egrampanchayat/utility/routes.dart';
import 'package:egrampanchayat/utility/theme.dart';
import 'package:egrampanchayat/utility/toaster_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HomeController extends GetxController {
  // Checkbox Variable
  RxBool cashCheckbox = false.obs;
  RxBool chequeCheckbox = false.obs;

  // Date Picker Variable
  var selectedDate = DateTime.now().obs;
  RxString formattedDate = ''.obs;
  RxString dateToSendToApi = ''.obs;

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

  // Product Details Save Data map
  RxMap<String, dynamic> historyEditData = <String, dynamic>{}.obs;

  // Life cycle Method

  @override
  void onInit() {
    super.onInit();
  }

  // History List Id variable
  var historyId = RxnString();

  @override
  void onReady() {
    super.onReady();
    var arguments = Get.arguments;

    if (arguments != null && arguments['historyId'] != null) {
      historyId.value = arguments['historyId'].toString();
      getEditHistoryData(); // Fetch data for editing
    } else {
      historyId.value = null; // Ensure null for new data entries
    }
  }

  // Input Controllers

  TextEditingController village = TextEditingController();
  TextEditingController taluka = TextEditingController();
  TextEditingController district = TextEditingController();
  TextEditingController decOne = TextEditingController();
  TextEditingController decTwo = TextEditingController();
  TextEditingController decThree = TextEditingController();
  TextEditingController decFour = TextEditingController();
  TextEditingController chequeNo = TextEditingController();
  TextEditingController bankName = TextEditingController();

  // Error Variable

  RxString villageError = ''.obs;
  RxString talukaError = ''.obs;
  RxString districtError = ''.obs;
  RxString decOneError = ''.obs;
  RxString decTwoError = ''.obs;
  RxString decThreeError = ''.obs;
  RxString decFourError = ''.obs;

  // Village Validation

  void validateVillage(String value) {
    if (value.isEmpty) {
      villageError.value = 'Village name is required';
    } else {
      villageError.value = '';
    }
  }

  // Taluka Validation

  void validateTaluka(String value) {
    if (value.isEmpty) {
      talukaError.value = 'Taluka name is required';
    } else {
      talukaError.value = '';
    }
  }

  // District Validation

  void validateDistrict(String value) {
    if (value.isEmpty) {
      districtError.value = 'District name is required';
    } else {
      districtError.value = '';
    }
  }

  // DecOne Validation

  void validateDecOne(String value) {
    if (value.isEmpty) {
      decOneError.value = 'Description price is required';
    } else {
      decOneError.value = '';
    }
  }

  // DecTwo Validation

  void validateDecTwo(String value) {
    if (value.isEmpty) {
      decTwoError.value = 'Description price is required';
    } else {
      decTwoError.value = '';
    }
  }

  // DecThree Validation

  void validateDecThree(String value) {
    if (value.isEmpty) {
      decThreeError.value = 'Description price is required';
    } else {
      decThreeError.value = '';
    }
  }

  // DecFour Validation

  void validateDecFour(String value) {
    if (value.isEmpty) {
      decFourError.value = 'Description price is required';
    } else {
      decFourError.value = '';
    }
  }

  // On Submit Validation Function

  void saveUserData() {
    // Perform validations

    if (village.text == '') {
      villageError.value = 'Village name is required';
    }
    if (taluka.text == '') {
      talukaError.value = 'Taluka name is required';
    }
    if (district.text == '') {
      districtError.value = 'District name is required';
    }
    if (decOne.text == '') {
      decOneError.value = 'Description price is required';
    }
    if (decTwo.text == '') {
      decTwoError.value = 'Description price is required';
    }
    if (decThree.text == '') {
      decThreeError.value = 'Description price is required';
    }
    if (decFour.text == '') {
      decFourError.value = 'Description price is required';
    }

    // Check if there are no validation errors

    if (villageError.value == '' &&
        village.text.isNotEmpty &&
        talukaError.value == '' &&
        taluka.text.isNotEmpty &&
        districtError.value == '' &&
        district.text.isNotEmpty &&
        decOneError.value == '' &&
        decOne.text.isNotEmpty &&
        decTwoError.value == '' &&
        decTwo.text.isNotEmpty &&
        decThreeError.value == '' &&
        decThree.text.isNotEmpty &&
        decFourError.value == '' &&
        decFour.text.isNotEmpty) {
      // All validations passed, call the SaveData function

      saveData();
    }
  }

  // API Function for saveData (Save & Update Data)

  Future<void> saveData() async {
    if (Get.isSnackbarOpen) return;

    try {
      // Show loader
      appProgressBarIndicator();

      // Determine the payment method
      // String paymentMethod = cashCheckbox.value ? 'cash' : 'cheque';

      // Determine the payment method
      String getPaymentMethod() {
        if (cashCheckbox.value) return 'cash';
        if (chequeCheckbox.value) return 'cheque';
        return ''; // Default empty value if none is selected
      }

      // Params Pass For API
      var params = {
        'panchayat_name': village.text,
        'taluko': taluka.text,
        'district': district.text,
        'description_price_1': decOne.text,
        'description_price_2': decTwo.text,
        'description_price_3': decThree.text,
        'description_price_4': decFour.text,
        'payment_method': getPaymentMethod(),
        'cheque_no': chequeNo.text,
        'bank_name': bankName.text,
        'cheque_date': formattedDate.value,
      };

      // Add 'id' only when updating existing data
      if (historyId.value != null && historyId.value!.isNotEmpty) {
        params['id'] = historyId.value!;
      }

      print(params);

      // API Calling

      final response = await ApiServices.postPublicSingle(
          Environment.savaDataInvoice, params);

      var responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        // Clear Inputs Value
        _clearInputs();

        // Off Loader
        Get.back();

        // Toaster Message
        toasterMessage(responseData['message'], success);

        // Route for History Screen
        Get.offAllNamed(AppRouter.history);
      } else {
        // Off Loader
        Get.back();

        // Toaster Message
        toasterMessage(responseData['message'], error);
      }
    } catch (e) {
      // Off Loader
      Get.back();

      print(e);
    }
  }

  // Function to clear input fields

  void _clearInputs() {
    village.clear();
    taluka.clear();
    district.clear();
    decOne.clear();
    decTwo.clear();
    decThree.clear();
    decFour.clear();
    chequeNo.clear();
    bankName.clear();
    formattedDate.value = '';
  }

  // Edit History Data Details API Function

  Future<void> getEditHistoryData() async {
    if (Get.isSnackbarOpen) return;

    try {
      // Loader
      appProgressBarIndicator();

      // Fetch the Products Details data
      final response = await ApiServices.postPublicSingle(
          '${Environment.editInvoiceData}/$historyId', {});

      // Response Save For API
      var responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && responseData['status'] == 'success') {
        // API Data Save Variable
        historyEditData.value = responseData['data'] ?? {};

        // Input Value patch

        village.text = historyEditData['panchayat_name'].toString();
        taluka.text = historyEditData['taluko'].toString();
        district.text = historyEditData['district'].toString();
        decOne.text = historyEditData['description_price_1'].toString();
        decTwo.text = historyEditData['description_price_2'].toString();
        decThree.text = historyEditData['description_price_3'].toString();
        decFour.text = historyEditData['description_price_4'].toString();
        chequeNo.text = historyEditData['cheque_no']?.toString() ?? '';
        bankName.text = historyEditData['bank_name']?.toString() ?? '';
        formattedDate.value = historyEditData['cheque_date']?.toString() ?? '';

        // ✅ Set Checkbox based on API Response
        String paymentMethods =
            historyEditData['payment_method']?.toString() ?? '';
        if (paymentMethods == 'cash') {
          cashCheckbox.value = true;
          chequeCheckbox.value = false;
        } else if (paymentMethods == 'cheque') {
          cashCheckbox.value = false;
          chequeCheckbox.value = true;
        } else {
          // Default state if payment_method is not defined
          cashCheckbox.value = false;
          chequeCheckbox.value = false;
        }

        Get.back();
      } else {
        Get.back();

        // Toaster Message
        toasterMessage(responseData['message'], error);
      }
    } catch (e) {
      Get.back();
      print(e);
    }
  }
}
