class BirthdayCalculator {
  static DateTime _birthdayInYear(DateTime dob, int year) {
    final isLeapYear =
        DateTime(year, 3, 1).difference(DateTime(year, 2, 1)).inDays == 29;

    if (dob.month == 2 && dob.day == 29 && !isLeapYear) {
      return DateTime(year, 2, 28);
    }

    return DateTime(year, dob.month, dob.day);
  }

  static DateTime nextBirthday(DateTime dob, DateTime today) {
    final normalizedToday =
        DateTime(today.year, today.month, today.day);

    final thisYear = _birthdayInYear(dob, today.year);

    if (!thisYear.isBefore(normalizedToday)) {
      return thisYear;
    }

    return _birthdayInYear(dob, today.year + 1);
  }

  static int daysUntilBirthday(DateTime dob, DateTime today) {
    final todayDate = DateTime(today.year, today.month, today.day);
    return nextBirthday(dob, today).difference(todayDate).inDays;
  }

  static int ageOnNextBirthday(DateTime dob, DateTime today) {
    return nextBirthday(dob, today).year - dob.year;
  }
}