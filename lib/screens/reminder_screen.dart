import 'package:flutter/material.dart';
import '../models/reminder.dart';
import '../services/notification_service.dart';
import '../widgets/reminder_form.dart';
import 'package:intl/intl.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  final List<Reminder> _reminders = [];

  @override
  void initState() {
    super.initState();
    NotificationService().init();
  }

  void _addReminder(Reminder reminder) {
    setState(() => _reminders.add(reminder));
    NotificationService().scheduleNotification(
      title: reminder.title,
      dateTime: reminder.dateTime,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reminders"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ReminderForm(onAdd: _addReminder),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _reminders.length,
                itemBuilder: (context, index) {
                  final r = _reminders[index];
                  return Card(
                    child: ListTile(
                      title: Text(r.title),
                      subtitle: Text(
                        DateFormat('yyyy-MM-dd HH:mm').format(r.dateTime),
                      ),
                      leading: const Icon(Icons.alarm),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
