import 'package:intl/intl.dart';

/// Memformat angka ke format mata uang Indonesia.
/// Contoh: 3000000 -> "Rp 3.000.000"
String formatCurrencyId(num value) {
  return NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  ).format(value);
}

/// Memformat angka tanpa simbol (hanya pemisah ribuan).
/// Contoh: 3000000 -> "3.000.000"
String formatNumberId(num value) {
  return NumberFormat('#,###', 'id_ID').format(value.round());
}
