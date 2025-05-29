import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DateTimeFormater {
  /// Converts UTC time to the user's local time zone.
  static DateTime convertUtcToLocal(String utcTime) {
    DateTime utcDateTime = DateTime.parse(utcTime).toUtc();
    return utcDateTime.toLocal();
  }

  /// Converts a local time to UTC.
  static String convertLocalToUtc(DateTime localTime) {
    DateTime utcDateTime = localTime.toUtc();
    return utcDateTime.toIso8601String();
  }

  /// will return HH:MM local from HH:MM utc
  static String? convertHHMMutcToLocal(String? utcTimeString) {
    try {
      if (utcTimeString?.isEmpty ?? true) return null;

      // Parse the UTC time string into a DateTime object
      DateTime utcTime = DateFormat("HH:mm").parse(utcTimeString!);

      // Explicitly set the time zone to UTC
      DateTime utcTimeWithZone = DateTime.utc(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        utcTime.hour,
        utcTime.minute,
      );

      // Convert the UTC time to local time
      DateTime localTime = utcTimeWithZone.toLocal();

      // Format the local time as needed
      String formattedLocalTime = DateFormat("HH:mm").format(localTime);
      return formattedLocalTime;
    } catch (e) {
      return null;
    }
  }

  /// return local time to HH:MM utc format
  static String? convertLocalToHHMMutc(DateTime? localTime) {
    try {
      if (localTime == null) return null;

      // Convert the local time to UTC
      DateTime utcTime = localTime.toUtc();

      // Format the UTC time as needed
      return DateFormat("HH:mm").format(utcTime);
    } catch (e) {
      return null;
    }
  }

  // return HH:MM AM/PM bu adding 5 hr 30 min to get indian time
  static String formatTimeAMPM(String? timestamp) {
    if (timestamp == null || timestamp.isEmpty) return '';
    try {
      // Parse the timestamp into a DateTime object
      final dateTime = DateTime.parse(timestamp);

      // Convert the DateTime to the user's local time zone
      final localDateTime = dateTime.toLocal();

      // Add 5 hours and 30 minutes to the localDateTime
      final updatedDateTime =
          localDateTime.add(const Duration(hours: 5, minutes: 30));

      // Format the time in AM/PM format
      final formattedTime = DateFormat.jm().format(updatedDateTime);

      return formattedTime;
    } catch (_) {
      return '';
    }
  }

  // static int getMinToCurrentTime(String value){
  //   try{
  //     final dateTime = DateTime.tryParse(value);
  //     final diff = DateTime.now().difference()
  //   }catch(e){

  //   }
  // }

  // Convert the DateTime to the user's local time zone
  static String formatDateOnly(String dateTime) {
    final date = DateTime.tryParse(
        dateTime); // Convert the DateTime to the user's local time zone
    if (date == null) return '';
    final localDateTime = date.toLocal();
    final updatedDateTime =
        localDateTime.add(const Duration(hours: 5, minutes: 30));
    final formattedDate = DateFormat('yMMMd').format(updatedDateTime);
    return formattedDate;
  }

  static String formatDateAsMonthDay(String dateTime) {
    final date = DateTime.tryParse(dateTime);
    if (date == null) return '';
    final localDateTime =
        date.toLocal().add(const Duration(hours: 5, minutes: 30));
    return DateFormat('MMMM d').format(localDateTime);
  }

  static String formatTimeOnly(String dateTime) {
    final date = DateTime.tryParse(
        dateTime); // Convert the DateTime to the user's local time zone
    if (date == null) return '';
    final localDateTime = date.toLocal();

    // Add 5 hours and 30 minutes to the localDateTime
    final updatedDateTime =
        localDateTime.add(const Duration(hours: 5, minutes: 30));
    final formattedTime = DateFormat.jm().format(updatedDateTime);
    return formattedTime;
  }

  // return HH:MM AM/PM bu adding 5 hr 30 min to get indian time
  static String formatTimeAMPMDate(String? timestamp) {
    if (timestamp == null || timestamp.isEmpty) return '';
    try {
      // Parse the timestamp into a DateTime object
      final dateTime = DateTime.parse(timestamp);

      // Convert the DateTime to the user's local time zone
      final localDateTime = dateTime.toLocal();

      // Add 5 hours and 30 minutes to the localDateTime
      final updatedDateTime =
          localDateTime.add(const Duration(hours: 5, minutes: 30));

      // Format the date
      final formattedDate = DateFormat('yMMMd').format(updatedDateTime);

      // Format the time in AM/PM format
      final formattedTime = DateFormat.jm().format(updatedDateTime);

      // Combine date and time
      return '$formattedDate $formattedTime';
    } catch (_) {
      return '';
    }
  }

  static DateTime convertToUtc(DateTime dateTime) {
    return dateTime.add(const Duration(hours: 5, minutes: 30));
  }

  static Map<String, dynamic>? checkCurrentDateMatch(List<String> dates) {
    final taskController = Get.find<CreateTaskController>();

    // Get the current selected date in 'yyyy-MM-dd' format
    String currentDate = taskController.deadlineDate.value;

    // Check if the current date matches any date in the list
    for (String date in dates) {
      if (date == currentDate) {
        return {
          'isMatched': true,
          'matchedDate': 'Action Date : $date',
        }; // Return the matched date and true
      }
    }

    return null; // Return null if no match is found
  }

  /// return format "11 NOV 12:15 AM"
  static String getDDMMHHMMformat(String? date) {
    if (date == null) return '';
    try {
      DateTime dateTime = DateTime.parse(date);
      return DateFormat('d MMM h:mm a').format(dateTime);
    } catch (e) {
      return '';
    }
  }

  static String formatDateTimeDDMMYYYYHHMMSS(DateTime dateTime,
      {bool convertToLocal = true}) {
    // Convert UTC time to IST (UTC+5:30)
    if (convertToLocal) {
      dateTime = dateTime.add(const Duration(hours: 5, minutes: 30));
    }

    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final year = dateTime.year.toString();
    final hours = dateTime.hour.toString().padLeft(2, '0');
    final minutes = dateTime.minute.toString().padLeft(2, '0');
    final seconds = dateTime.second.toString().padLeft(2, '0');

    // Format the date and time using string interpolation
    return '$day/$month/$year, $hours:$minutes:$seconds';
  }

  static String getDateByDayMonthYear(String date) {
    if (date.isEmpty) return '';
    DateTime dateTime = DateTime.parse(date);
    String formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);
    return formattedDate;
  }

  static String formatDateTime(String dateString, String timeString) {
    DateTime dateTime;
    try {
      dateTime = DateTime.parse('$dateString $timeString');
    } on FormatException catch (_) {
      return '$dateString , $timeString'; // Or return any default value you prefer
    } catch (e) {
      return '$dateString , $timeString';
    }

    final DateFormat dayMonthFormat =
        DateFormat('d MMM'); // Format for day and month
    final DateFormat timeFormat =
        DateFormat('h:mm a'); // Format for time (12-hour with AM/PM)

    final String formattedDate = dayMonthFormat.format(dateTime);
    final String formattedTime = timeFormat.format(dateTime);

    return '$formattedDate, $formattedTime';
  }

  /// format date string to DD-MM-YYYY
  static String formatDateToDDMMYYYY(String dateStr) {
    try {
      DateTime dateTime = DateTime.parse(dateStr);
      String formattedDate = DateFormat('dd-MM-yyyy').format(dateTime);
      return formattedDate;
    } catch (e) {
      return '';
    }
  }

  static String dateTimeFormat(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static String formatDateForPinnedTaskCard(String deadline) {
    try {
      // Parse the date string to a DateTime object
      DateTime parsedDate = DateTime.parse(deadline);
      // Format the date
      return DateFormat('MMMM d EEEE yyyy').format(parsedDate);
    } catch (e) {
      // Fallback in case of an error
      return 'Invalid Date';
    }
  }

  /// Returns the difference in format HH:MM
  static String calculateDateDifferenceHHMM(DateTime date1, DateTime date2) {
    Duration difference = date2.difference(date1);
    int hours = difference.inHours;
    int minutes = difference.inMinutes.remainder(60);

    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';
  }

  static int calculateDifferenceInHours(String date1, String date2) {
    DateTime? parseDate(String date) {
      try {
        // Try parsing with different formats
        var parsedDate = DateTime.tryParse(date);
        if (parsedDate != null) return parsedDate;

        // Try parsing the date format with the specific format used in the examples
        var formats = [
          DateFormat('yyyy-MM-dd'),
          DateFormat('yyyy-MM-ddTHH:mm:ss.SSS'),
          DateFormat('yyyy-MM-ddTHH:mm:ss.SSSSSS'),
        ];

        for (var format in formats) {
          try {
            parsedDate = format.parse(date);
            return parsedDate;
          } catch (e) {
            // Continue trying with next format
          }
        }

        return null;
      } catch (e) {
        return null;
      }
    }

    DateTime? firstDate = parseDate(date1);
    DateTime? secondDate = parseDate(date2);

    if (firstDate == null || secondDate == null) {
      throw ArgumentError('One or both dates are invalid');
    }

    Duration difference = secondDate.difference(firstDate);
    return difference.inHours;
  }

  // will return date as String type  yyyy-mm-dd
  static String getDateApi(DateTime? dateTime) {
    if (dateTime == null) return '';
    return DateFormat('yyyy-MM-dd').format(dateTime);
  }

  // return the difference between given time and current time
  static int countdownInSeconds(String timeString) {
    try {
      DateTime targetTime = DateTime.parse(timeString);
      DateTime currentTime = DateTime.now();
      Duration difference = targetTime.difference(currentTime);
      return difference.inSeconds;
    } catch (e) {
      return -1;
    }
  }

// will return week day
  static String getWeekDay(int? day) {
    switch (day) {
      case DateTime.monday:
        return 'Mon';
      case DateTime.tuesday:
        return 'Tue';
      case DateTime.wednesday:
        return 'Wed';
      case DateTime.thursday:
        return 'Thu';
      case DateTime.friday:
        return 'Fri';
      case DateTime.saturday:
        return 'Sat';
      case DateTime.sunday:
        return 'Sun';
      default:
        return '';
    }
  }
// will return week day
  static String getCompleteWeekDay(int? day) {
    switch (day) {
      case DateTime.monday:
        return 'Monday';
      case DateTime.tuesday:
        return 'Tuesday';
      case DateTime.wednesday:
        return 'Wednesday';
      case DateTime.thursday:
        return 'Thursday';
      case DateTime.friday:
        return 'Friday';
      case DateTime.saturday:
        return 'Saturday';
      case DateTime.sunday:
        return 'Sunday';
      default:
        return '';
    }
  }

  // will return week day
  static String getMonth(int day) {
    switch (day) {
      case DateTime.january:
        return 'Jan';
      case DateTime.february:
        return 'Feb';
      case DateTime.march:
        return 'Mar';
      case DateTime.april:
        return 'Apr';
      case DateTime.may:
        return 'May';
      case DateTime.june:
        return 'Jun';
      case DateTime.july:
        return 'Jul';
      case DateTime.august:
        return 'Aug';
      case DateTime.september:
        return 'Sep';
      case DateTime.october:
        return 'Oct';
      case DateTime.november:
        return 'Nov';
      case DateTime.december:
        return 'Dec';
      default:
        return '';
    }
  }

  static String getMonthFull(int month) {
    switch (month) {
      case DateTime.january:
        return 'January';
      case DateTime.february:
        return 'February';
      case DateTime.march:
        return 'March';
      case DateTime.april:
        return 'April';
      case DateTime.may:
        return 'May';
      case DateTime.june:
        return 'June';
      case DateTime.july:
        return 'July';
      case DateTime.august:
        return 'August';
      case DateTime.september:
        return 'September';
      case DateTime.october:
        return 'October';
      case DateTime.november:
        return 'November';
      case DateTime.december:
        return 'December';
      default:
        return '';
    }
  }

  // return "45 Hours 24 Minutes" minutes
  static String convertMinutesToHourMinuteFormat(int totalMinutes) {
    int hours = totalMinutes ~/ 60; // Calculate the number of hours
    int minutes = totalMinutes % 60; // Calculate the remaining minutes

    if (hours == 0) {
      return "$minutes Min${minutes != 1 ? 's' : ''}";
    } else {
      return "$hours Hr${hours != 1 ? 's' : ''} $minutes Min${minutes != 1 ? 's' : ''}";
    }
  }

  static String timeAgoString(String? formattedString, {bool uts = true}) {
    try {
      return timeAgo(DateTime.parse(formattedString ?? '')
          .add(uts ? const Duration() : const Duration(hours: 5, minutes: 30)));
    } catch (e) {
      return '';
    }
  }

  static String timeAgo(DateTime dateTime) {
    final Duration difference = DateTime.now().difference(dateTime);

    if (difference.inDays >= 30) {
      // Divide total days by 30 to get the approximate number of months
      final int months = (difference.inDays / 30).floor();
      return months > 1 ? '$months months ago' : '1 month ago';
    } else if (difference.inDays > 1) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays == 1) {
      return '1 day ago';
    } else if (difference.inHours > 1) {
      return '${difference.inHours} hours ago';
    } else if (difference.inHours == 1) {
      return '1 hour ago';
    } else if (difference.inMinutes > 1) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inMinutes == 1) {
      return '1 min ago';
    } else {
      return 'Just now';
    }
  }

  // return time from int second (MM:SS)
  static String getDurtionFromSeconds(int sec) {
    // Calculate minutes and seconds
    int minutes = sec ~/ 60; // Integer division to get minutes
    int seconds = sec % 60; // Remainder to get seconds

    // Format minutes and seconds to always have two digits
    String formattedMinutes = minutes.toString().padLeft(2, '0');
    String formattedSeconds = seconds.toString().padLeft(2, '0');

    // Return the formatted duration
    return '$formattedMinutes:$formattedSeconds';
  }

// Return time from milliseconds (MM:SS:MS)
  static String getDurationFromMilliseconds(int milliseconds) {
    // Calculate minutes, seconds, and milliseconds
    int minutes = milliseconds ~/ 60000; // 1 minute = 60,000 milliseconds
    int seconds =
        (milliseconds % 60000) ~/ 1000; // Remaining milliseconds to seconds
    int millisec = (milliseconds % 1000); // Remaining milliseconds

    // Format minutes, seconds, and milliseconds to always have two digits
    String formattedMinutes = minutes.toString().padLeft(2, '0');
    String formattedSeconds = seconds.toString().padLeft(2, '0');
    String formattedMilliseconds =
        millisec.toString().padLeft(3, '0'); // Ensure 3 digits for milliseconds

    // Return the formatted duration
    return '$formattedMinutes:$formattedSeconds:$formattedMilliseconds';
  }

  // retrun total seconds from (MM:SS)
  static int convertMMSSToTotalSeconds(String time) {
    try {
      // Split the string into minutes and seconds
      List<String> parts = time.split(':');
      if (parts.length == 1) return 1;

      // Parse minutes and seconds as integers
      int minutes = int.parse(parts[0]);
      int seconds = int.parse(parts[1]);

      // Calculate total seconds
      return (minutes * 60) + seconds;
    } catch (e) {
      return 1;
    }
  }

  // Return total milliseconds from (MM:SS:MS)
  static int convertMMSSMSToTotalMilliseconds(String time) {
    try {
      // Split the string into minutes, seconds, and milliseconds
      List<String> parts = time.split(':');
      if (parts.length < 2) return 1000; // Default to 1 second (1000 ms)

      // Parse minutes, seconds, and milliseconds
      int minutes = int.parse(parts[0]);
      int seconds = int.parse(parts[1]);
      int milliseconds = parts.length > 2 ? int.parse(parts[2]) : 0;

      // Calculate total milliseconds
      return (minutes * 60 * 1000) + (seconds * 1000) + milliseconds;
    } catch (e) {
      return 1000; // Default to 1 second (1000 ms) on error
    }
  }

  //  2020-10-12
  static String formatYearMonthDate(String date) {
    if (date.isEmpty) return '';
    DateTime dateTime = DateTime.parse(date);
    String formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);
    return formattedDate;
  }

  static String formatYearMonthDate2(String date) {
    try {
      DateTime parsedDate;

      // Handle "MMM dd, yyyy" format (e.g., "Mar 10, 2025")
      if (RegExp(r'^[A-Za-z]{3} \d{1,2}, \d{4}$').hasMatch(date)) {
        parsedDate = DateFormat("MMM dd, yyyy").parse(date);
      } else {
        // Try parsing directly
        parsedDate = DateTime.parse(date);
      }

      // Convert to "yyyy-MM-dd"
      return DateFormat("yyyy-MM-dd").format(parsedDate);
    } catch (e) {
      return date; // Return original if parsing fails
    }
  }

  /// return format  == > 13:30
  static String extractTime(String date) {
    if (date == '') return '';
    DateTime dateTime =
        DateTime.parse(date).add(const Duration(hours: 5, minutes: 30));
    final DateFormat formatter = DateFormat('HH:mm');
    return formatter.format(dateTime);
  }

  /// will return Today,Yesterday, then dates
  static String formatDateForChat(String? time) {
    if (time == null) return '';
    final timestamp = convertUtcToLocal(time);
    if (timestamp == null) return '';
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final formattedDate = DateFormat('dd-MM-yyyy');

    if (timestamp.isAfter(today)) {
      return 'Today';
    } else if (timestamp.isAfter(yesterday)) {
      return 'Yesterday';
    } else {
      return formattedDate.format(timestamp);
    }
  }

  static bool isTodayInRange(String startDate, String endDate) {
    DateTime today = DateTime.now();
    DateTime? start = DateTime.tryParse(startDate);
    DateTime? end = DateTime.tryParse(endDate);
    if (start == null || end == null) return false;

    return today.isAfter(start.subtract(const Duration(days: 1))) &&
        today.isBefore(end.add(const Duration(days: 1)));
  }

  ///convert 2001-09-22 to DateTime
  static DateTime? convertStringToDateTime(String value) {
    try {
      if (value.isEmpty) {
        return null;
      }
      final list = value.split('-').map((e) => int.parse(e)).toList();
      if (list.length != 3) {
        return null;
      }
      return DateTime(list.first, list[1], list.last);
    } catch (e) {
      return null;
    }
    return null;
  }
}
