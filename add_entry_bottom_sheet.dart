import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:to_do/widgets/journal_entry_modal.dart';
import 'package:to_do/services/notification_service.dart';

class AddEntryBottomSheet extends StatefulWidget {
  final Function(JournalEntry) onSave;

  const AddEntryBottomSheet({required this.onSave, super.key});

  @override
  State<AddEntryBottomSheet> createState() => _AddEntryBottomSheetState();
}

class _AddEntryBottomSheetState extends State<AddEntryBottomSheet> {
  final TextEditingController _titleEditingController = TextEditingController();

  final TextEditingController _contentEditingController =
      TextEditingController();

  DateTime? reminderDateTime;

  Future<void> _selectReminder() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
      initialDate: DateTime.now(),
    );

    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    setState(() {
      reminderDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _saveEntry() async {
    if (_titleEditingController.text.trim().isEmpty) {
      return;
    }

    final entry = JournalEntry(
      id: '0',
      title: _titleEditingController.text,
      content: _contentEditingController.text,
      date: DateFormat('dd/MM/yyyy').format(DateTime.now()),
    );

    widget.onSave(entry);

    if (reminderDateTime != null) {
      await NotificationService.schedule(
        entry.title,
        entry.content,
        reminderDateTime!,
      );
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleEditingController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Title',
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _contentEditingController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Content',
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _selectReminder,
                icon: const Icon(Icons.notifications),
                label: Text(
                  reminderDateTime == null
                      ? 'Set Reminder'
                      : 'Reminder: ${DateFormat('dd/MM/yyyy hh:mm a').format(reminderDateTime!)}',
                ),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: Color.fromARGB(255, 204, 6, 65)),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: _saveEntry,
                  child: const Text(
                    'Save',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
