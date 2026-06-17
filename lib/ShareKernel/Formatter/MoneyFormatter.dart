import 'package:intl/intl.dart';

String formatAmount(double a) {
  if (a >= 1e12) {
    return 'Rp ${(a / 1e12).toStringAsFixed(2)} T';
  } else if (a >= 1e9) {
    return 'Rp ${(a / 1e9).toStringAsFixed(2)} M';
  } else if (a >= 1e6) {
    return 'Rp ${(a / 1e6).toStringAsFixed(2)} JT';
  } else if (a >= 1e3) {
    return 'Rp ${(a / 1e3).toStringAsFixed(2)} rb';
  } else {
    return 'Rp ${a.toStringAsFixed(0)}';
  }
}

String formatRupiahStr(String? amountStr) {
  if (amountStr == null || amountStr.isEmpty) return "";

  double? amount =
      double.tryParse(amountStr.replaceAll('.', '').replaceAll(',', ''));

  return formatRupiah(amount);
}

String formatRupiah(double? amount) {
  if (amount == null) return "-";

  final formatter =
      NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  return formatter.format(amount);
}

int? parseCurrency(String text) {
  final clean = text.replaceAll(RegExp(r'[^0-9]'), '');
  if (clean.isEmpty) return null;
  return int.tryParse(clean);
}
