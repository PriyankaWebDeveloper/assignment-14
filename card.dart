import 'package:flutter/material.dart';
import 'package:to_do/widgets/journal_entry_modal.dart';

class EntryCard extends StatelessWidget {
  final JournalEntry entry;
  const EntryCard({required this.entry, super.key});

  // this page will do the designing of widgets
  @override
  Widget build(BuildContext context) {
    return Card(
      // for boxes in each
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      color: const Color.fromARGB(255, 218, 243, 198),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          // to make data in left
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry.title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),
            Text(
              entry.content,
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),

            const SizedBox(height: 10),
            Text(
              entry.date,
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
