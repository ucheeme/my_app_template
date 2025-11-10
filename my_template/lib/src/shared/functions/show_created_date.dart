import 'package:intl/intl.dart';

class AppDate {
  static String showCreatedDate(String createdAt) {
    final now = DateTime.now();
    final createdAtDate = DateTime.parse(createdAt);
    final difference = now.difference(createdAtDate);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return DateFormat('d MMMM, y').format(createdAtDate);
    }
  }
}
