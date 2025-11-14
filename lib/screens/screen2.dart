import 'package:flutter/material.dart';
import 'package:notification/models/notification.dart';
import 'package:notification/screens/dashboard_screen.dart';
import '../models/notification_model.dart';
import '../services/notification_service.dart';

class ComposerScreen extends StatefulWidget {
  const ComposerScreen({super.key});

  @override
  State<ComposerScreen> createState() => _ComposerScreenState();
}

class _ComposerScreenState extends State<ComposerScreen> {
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedType = 'Info';

  final NotificationService _service = NotificationService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Notification')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _messageController,
              decoration: const InputDecoration(labelText: 'Message'),
            ),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: _selectedType,
              items: const [
                DropdownMenuItem(value: 'Info', child: Text('Info')),
                DropdownMenuItem(value: 'Warning', child: Text('Warning')),
                DropdownMenuItem(value: 'Success', child: Text('Success')),
              ],
              onChanged: (val) => setState(() => _selectedType = val!),
            ),
            const SizedBox(height: 20),

            // 🔊 Preview Sound Button
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text('Preview Sound'),
                onPressed: () {
                  _service.playSound(_selectedType);
                },
              ),
            ),

            const SizedBox(height: 20),

            // 🚀 Send Button
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.send),
                label: const Text('Send Notification'),
                onPressed: () {
                  if (_titleController.text.isEmpty ||
                      _messageController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please fill all fields'),
                      ),
                    );
                    return;
                  }

                  final newNotification = AppNotification(
                    title: _titleController.text,
                    message: _messageController.text,
                    type: _selectedType,
                    time: DateTime.now(),
                  );

                  _service.sendNotification(newNotification);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
