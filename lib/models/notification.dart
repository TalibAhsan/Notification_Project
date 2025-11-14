class AppNotification {
  final String title;
  final String message;
  final String type; // Info, Warning, Success
  final DateTime time;

  AppNotification({
    required this.title,
    required this.message,
    required this.type,
    required this.time,
  });
}
