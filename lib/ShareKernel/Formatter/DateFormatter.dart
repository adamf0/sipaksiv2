import 'package:intl/intl.dart';

String formatTanggal(DateTime? date) {
  if (date == null) return '';
  return DateFormat("EEEE, dd MMMM yyyy", "id").format(date);
}

String formatTanggalFromString(String? date) {
  if (date == null) return '';

  // Convert the string to DateTime
  DateTime? parsedDate = DateTime.tryParse(date);

  // If parsing failed, return an empty string
  if (parsedDate == null) return '';

  // Return formatted date in "EEEE, dd MMMM yyyy" format
  return DateFormat("EEEE, dd MMMM yyyy", "id").format(parsedDate);
}
