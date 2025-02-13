class Environment {
  static const bool production = true;

  static const String baseUrl =
      'https://laravel-api.emaad-infotech.com/e-garm-panchayat/';

  static const String savaDataInvoice = baseUrl + 'receipt-data-save';
  static const String invoiceList = baseUrl + 'receipt-list';
  static const String invoiceDownload = baseUrl + 'download-invoice';
  static const String receiptDownload = baseUrl + 'download-receipt';
  static const String editInvoiceData = baseUrl + 'receipt-list/edit';
}
