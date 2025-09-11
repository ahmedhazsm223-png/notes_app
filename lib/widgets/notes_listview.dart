import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_notes_app_flutter/cubits/note_cubit/note_cubit.dart';
import '../modal/note_modal.dart';
import 'notes_item.dart';

class NotesListView extends StatefulWidget {
  const NotesListView({super.key});

  @override
  State<NotesListView> createState() => _NotesListViewState();
}

class _NotesListViewState extends State<NotesListView> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteCubit, NoteState>(
      builder: (context, state) {
        List<NoteModal> notes = state is NoteSuccess ? state.notes : [];
        // List <NoteModal> notes =BlocProvider.of<NoteCubit>(context).notes?? [];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: ListView.builder(
            itemCount: notes.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: NotesItem(note: notes[i]),
              );
            },
          ),
        );
      },
    );
  }
}
