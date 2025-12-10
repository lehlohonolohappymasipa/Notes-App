import 'package:flutter/material.dart';
import 'package:notes_app/models/note_database.dart';
import 'package:notes_app/widgets/notes_tile.dart';
import 'package:provider/provider.dart';

import '../Theme/theme_provider.dart';

class NoteList extends StatefulWidget {
  const NoteList({super.key});

  @override
  State<NoteList> createState() => _NoteListState();
}

class _NoteListState extends State<NoteList> {
  //format Date
  String formatDateTime(DateTime dateTime) {
    final date = "${dateTime.day}/${dateTime.month}/${dateTime.year}";
    final hour = dateTime.hour > 12 ? dateTime.hour - 12 : dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    return "$date $hour:$minute $period";
  }

  @override
  void initState() {
    super.initState();
    // Fetch notes when the page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NoteDatabase>(context, listen: false).fetchNotes();
    });
  }

  //navigate to edit page then refresh if theres change
  Future<void> _navigateToEdit(BuildContext context, [int? noteId]) async {
    final result = await Navigator.pushNamed(
      context,
      '/readNote',
      arguments: noteId,
    );

    await Provider.of<NoteDatabase>(context, listen: false).fetchNotes();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Theme.of(context).brightness == Brightness.dark
                ? Icons.wb_sunny
                : Icons.nights_stay,
          ),
          onPressed: () {
            Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
          },
        ),
        title: const Text(
          'Notes',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: Consumer<NoteDatabase>(
        builder: (context, value, child) => Padding(
          padding: const EdgeInsets.only(top: 16.0),
          child: ListView.builder(
            itemCount: value.currentNotes.length,
            itemBuilder: (context, index) {
              //get individual note
              final currentNote = value.currentNotes[index];
              final formattedDate = formatDateTime(currentNote.createdAt);
              //return note UI
              return NotesTile(
                title: currentNote.title,
                date: formattedDate,
                onDelete: () async {
                  await value.deleteNote(currentNote.id);
                  await value.fetchNotes();
                  setState(() {});
                },
                onTap: () => _navigateToEdit(context, currentNote.id),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: Theme.of(context).colorScheme.onPrimary,
            width: 1,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        elevation: 0,
        onPressed: () => _navigateToEdit(context),
        child: Icon(
          Icons.add,
          color: Theme.of(context).colorScheme.onPrimary,
          size: 24,
        ),
      ),
    );
  }
}
