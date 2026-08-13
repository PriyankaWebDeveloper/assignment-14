import 'package:flutter/material.dart';
import 'package:to_do/data/data.dart';
import 'package:to_do/widgets/journal_entry_modal.dart';
import 'package:to_do/data/add_entry_bottom_sheet.dart';
import 'package:to_do/widgets/card.dart';

class TodoScreen extends StatefulWidget {
  // adding function to get setstate working
  // dnt write JournalEntry, just select from drop down
  final Function(JournalEntry) onSave; // will save data on homescreen
  const TodoScreen({required this.onSave, super.key});
  // update these 2 make save button working

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My To Do List",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView.builder(
        //scrollable view
        itemCount: listOfEntry.length,
        itemBuilder: (context, index) {
          return EntryCard(entry: listOfEntry[index]);
          // class name of card.dart
        },
      ),
      floatingActionButton: FloatingActionButton(
        // floatingActionButton
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),

            // add setstate funtion here
            builder: (context) {
              return AddEntryBottomSheet(
                onSave: (entry) {
                  setState(() {
                    listOfEntry.add(entry);
                    // refresh screen
                  });
                },
              );
            },
          );
        },
        backgroundColor: const Color.fromARGB(255, 3, 180, 142),
        child: Icon(Icons.add, color: const Color.fromARGB(255, 255, 255, 255)),
      ),
    );
  }
}
