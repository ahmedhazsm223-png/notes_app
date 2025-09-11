import 'package:flutter/material.dart';
import 'package:learn_notes_app_flutter/modal/note_modal.dart';

import '../widgets/note_edit_view_body.dart';

class NoteEditView extends StatelessWidget {
  const NoteEditView({super.key, required this.note});
  final NoteModal note;
  @override
  Widget build(BuildContext context) {
    return NoteEditViewBody(note: note);
  }
}
