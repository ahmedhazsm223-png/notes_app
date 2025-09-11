import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:learn_notes_app_flutter/constants.dart';
import 'package:learn_notes_app_flutter/cubits/note_cubit/note_cubit.dart';
import 'package:learn_notes_app_flutter/simple_bloc_observer.dart';
import 'package:learn_notes_app_flutter/views/notes_view.dart';
import 'modal/note_modal.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModalAdapter());
  await Hive.openBox<NoteModal>(kNotesBox);
  Bloc.observer = SimpleBlocObserver();
  runApp(const NotesApp());
}

class NotesApp extends StatefulWidget {
  const NotesApp({super.key});

  @override
  State<NotesApp> createState() => _NotesAppState();
}

class _NotesAppState extends State<NotesApp> {
  bool isDarkOrBright = true;

  void toggleTheme() {
    setState(() {
      isDarkOrBright = !isDarkOrBright;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NoteCubit()..fetchAllNotes()),
      ],
      child: MaterialApp(
        theme: isDarkOrBright ? ThemeData.dark() : ThemeData.light(),
        home: NotesView(
          isDarkOrBright: isDarkOrBright,
          toggleTheme: toggleTheme
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
