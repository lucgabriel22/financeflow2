import 'package:intl/intl.dart';

class AppUtils {
  static String formatCurrency(double value) {
    return NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$').format(value);
  }

  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }
}

class AppCategories {
  static const List<String> all = [
    'Alimentação',
    'Transporte',
    'Lazer',
    'Saúde',
    'Outros',
  ];
}

class AppColors {
  static const primary = 0xFF2563EB;
  static const income = 0xFF16A34A;
  static const expense = 0xFFDC2626;
  static const background = 0xFFF1F5F9;
  static const card = 0xFFFFFFFF;
}
