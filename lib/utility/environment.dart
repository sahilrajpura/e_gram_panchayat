class Environment {
  static const bool production = true;

  static const String baseUrl =
      'https://laravel-api.emaad-infotech.com/e-garm-panchayat/';

  static const String savaDataInvoice = baseUrl + 'recipe-data-save';
  static const String invoiceList = baseUrl + 'recipe-list';
  static const String invoiceDownload = baseUrl + 'download-invoice';
  static const String receiptDownload = baseUrl + 'download-recipe';
  static const String editInvoiceData = baseUrl + 'recipe-list/edit';
}
