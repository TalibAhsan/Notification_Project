import 'package:flutter/material.dart';
import 'package:notification/models/notification.dart';
import 'package:notification/screens/screen2.dart';
import 'package:notification/services/notification_services.dart';
import '../widgets/notification_card.dart';
import '../models/notification_model.dart';
import 'composer_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final NotificationService _service = NotificationService();
  @override
  Widget build(BuildContext context) {
    List<AppNotification> notifications = _service.getNotifications();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Dashboard'),
        centerTitle: true,
      ),
      body: notifications.isEmpty
          ? const Center(child: Text('No notifications yet!'))
          : ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                return NotificationCard(notification: notifications[index]);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ComposerScreen()),
          );
          setState(() {}); // refresh after coming back
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}



class NotificationService {
  // Return notifications; replace with real data source as needed.
  List<AppNotification> getNotifications() {
    return <AppNotification>[];
  }

  void sendNotification(AppNotification newNotification) {}

  void playSound(String selectedType) {}
}

class NotificationCard extends StatelessWidget {
  final AppNotification notification;
  const NotificationCard({Key? key, required this.notification}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(notification.toString()),
        // Optionally add subtitle or trailing widgets if your AppNotification has fields like 'body' or 'timestamp'
      ),
    );
  }
}




