class AppDateFormatter {
  static String formatDate(DateTime date) {
    final localDate = date.toLocal();

    return '${localDate.day}/${localDate.month}/${localDate.year}';
  }
}
