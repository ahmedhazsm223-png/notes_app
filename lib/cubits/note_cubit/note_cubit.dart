import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:learn_notes_app_flutter/constants.dart';
import 'package:learn_notes_app_flutter/modal/note_modal.dart';
import 'package:meta/meta.dart';

part 'note_state.dart';

class NoteCubit extends Cubit<NoteState> {
  NoteCubit() : super(NoteInitial());

  List<NoteModal>? notes;
  Color? color;

  void fetchAllNotes() {
    var notesBox = Hive.box<NoteModal>(kNotesBox);

    notes = notesBox.values.toList();
    emit(NoteSuccess(notes: notes!));
  }
}
