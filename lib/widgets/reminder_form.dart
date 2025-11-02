import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/reminder.dart';

class ReminderForm extends StatefulWidget {
  final void Function(Reminder reminder) onAdd;

  const ReminderForm({super.key, required this.onAdd});

  @override
  State<ReminderForm> createState() => _ReminderFormState();
}

class _ReminderFormState extends State<ReminderForm> {
  final _titleController = TextEditingController();
  DateTime? _selectedDateTime;

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );
    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null) return;

    setState(() {
      _selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void _submit() {
    if (_titleController.text.isEmpty || _selectedDateTime == null) return;
    widget.onAdd(
      Reminder(title: _titleController.text, dateTime: _selectedDateTime!),
    );
    _titleController.clear();
    setState(() => _selectedDateTime = null);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _titleController,
          decoration: const InputDecoration(labelText: "Reminder title"),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                _selectedDateTime == null
                    ? "No time chosen"
                    : DateFormat('yyyy-MM-dd HH:mm').format(_selectedDateTime!),
              ),
            ),
            TextButton.icon(
              onPressed: _pickDateTime,
              icon: const Icon(Icons.schedule),
              label: const Text("Pick time"),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: _submit, child: const Text("Add Reminder")),
      ],
    );
  }
}
