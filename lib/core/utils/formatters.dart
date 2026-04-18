import 'package:intl/intl.dart';

abstract final class AppFormatters {
  static final NumberFormat _currency = NumberFormat.currency(
    locale: 'pt_BR',
    symbol: 'R\$',
    decimalDigits: 0,
  );

  static final DateFormat _date = DateFormat('dd/MM/yyyy', 'pt_BR');
  static final DateFormat _dateShort = DateFormat('dd/MM', 'pt_BR');
  static final DateFormat _time = DateFormat('HH:mm', 'pt_BR');
  static final DateFormat _dayOfWeek = DateFormat('EEEE', 'pt_BR');
  static final DateFormat _monthYear = DateFormat('MMMM yyyy', 'pt_BR');
  static final DateFormat _dayMonth = DateFormat("dd 'de' MMMM", 'pt_BR');
  static final DateFormat _full = DateFormat("EEEE, dd 'de' MMMM", 'pt_BR');

  static String currency(double value) => _currency.format(value);

  static String date(DateTime dt) => _date.format(dt);

  static String dateShort(DateTime dt) => _dateShort.format(dt);

  static String time(DateTime dt) => _time.format(dt);

  static String dayOfWeek(DateTime dt) =>
      _dayOfWeek.format(dt).capitalize();

  static String monthYear(DateTime dt) =>
      _monthYear.format(dt).capitalize();

  static String dayMonth(DateTime dt) => _dayMonth.format(dt);

  static String fullDate(DateTime dt) => _full.format(dt).capitalize();

  static String duration(int minutes) {
    if (minutes < 60) return '${minutes}min';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (m == 0) return '${h}h';
    return '${h}h${m.toString().padLeft(2, '0')}';
  }

  static String relativeDate(DateTime dt) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(dt.year, dt.month, dt.day);
    final diff = target.difference(today).inDays;

    if (diff == 0) return 'Hoje';
    if (diff == 1) return 'Amanhã';
    if (diff == -1) return 'Ontem';
    if (diff > 0 && diff < 7) return dayOfWeek(dt);
    return dateShort(dt);
  }
}

extension StringCapitalize on String {
  String capitalize() =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
