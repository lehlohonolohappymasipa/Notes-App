import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:notes_app/models/note.dart';
import 'package:path_provider/path_provider.dart';

class NoteDatabase with ChangeNotifier {
  static late Isar isar;

  // I N I T I A L I Z E - D A T A B A S E
  static Future<void> initialize() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open([NoteSchema], directory: dir.path);
  }

  // list of notes
  final List<Note> currentNotes = [];

  // C R E A T E - a note and save to db
  Future<void> addNote(
    String noteTitle,
    String noteContent,
    DateTime createdAt,
  ) async {
    //create a new note object
    final newNote = Note()
      ..title = noteTitle
      ..content = noteContent
      ..createdAt = createdAt;
    //save to db
    await isar.writeTxn(() => isar.notes.put(newNote));

    // re - read notes from db
    await fetchNotes();
  }

  // R E A D - notes from db
  Future<void> fetchNotes() async {
    final notesFromDb = await isar.notes.where().findAll();
    currentNotes.clear();
    currentNotes.addAll(notesFromDb);
    notifyListeners();
  }

  // U P D A T E - a note in db
  Future<void> updateNote(
    int id,
    String newTitle,
    String newContent,
    DateTime lastEdited,
  ) async {
    final note = await isar.notes.get(id);
    if (note != null) {
      note.title = newTitle;
      note.content = newContent;
      await isar.writeTxn(() => isar.notes.put(note));
      await fetchNotes();
      notifyListeners();
    }
  }

  // D E L E T E - a note from db
  Future<void> deleteNote(int id) async {
    await isar.writeTxn(() => isar.notes.delete(id));
    await fetchNotes();
    notifyListeners();
  }
}
