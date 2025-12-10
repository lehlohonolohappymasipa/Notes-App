import 'package:flutter/material.dart';
import 'package:notes_app/Theme/theme_provider.dart';
import 'package:notes_app/pages/note_list.dart';
import 'package:notes_app/pages/notes_page.dart';
import 'package:provider/provider.dart';

import 'models/note_database.dart';

void main() async {
  //initiakise note isar database
  WidgetsFlutterBinding.ensureInitialized();
  await NoteDatabase.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NoteDatabase()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //get theme
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const NoteList(),
      theme: themeProvider.themeData,
      routes: {'/noteList': (context) => const NoteList()},
      onGenerateRoute: (settings) {
        if (settings.name == '/readNote') {
          final noteId = settings.arguments as int?;
          return MaterialPageRoute(
            builder: (context) => NotesPage(noteId: noteId),
          );
        }
        return null;
      },
    );
  }
}
