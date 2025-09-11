import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_notes_app_flutter/cubits/note_cubit/note_cubit.dart';
import 'package:learn_notes_app_flutter/modal/note_modal.dart';
import 'custom_text_fromfield.dart';
import 'edit_color_listview.dart';

class NoteEditViewBody extends StatefulWidget {
  const NoteEditViewBody({super.key, required this.note});
  final NoteModal note;
  @override
  State<NoteEditViewBody> createState() => _NoteEditViewBodyState();
}

class _NoteEditViewBodyState extends State<NoteEditViewBody> {
  String? title, subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(height: 100),
                Text(
                  'Edit Note',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),

                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: IconButton(
                    onPressed: () {
                      widget.note.title = title ?? widget.note.title;
                      widget.note.subTitle = subtitle ?? widget.note.subTitle;
                      widget.note.save();
                      BlocProvider.of<NoteCubit>(context).fetchAllNotes();

                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.check),
                  ),
                ),
              ],
            ),
            Column(
              children: [
                CustomTextFromField(
                  onChanged: (value) {
                    title = value;
                  },
                  horizontal: 12,
                  text: 'Title',
                ),
                SizedBox(height: 20),
                CustomTextFromField(
                  onChanged: (value) {
                    subtitle = value;
                  },
                  text: 'Content',
                  vertical: 80,
                  horizontal: 12,
                ),
                SizedBox(height: 30),
                SizedBox(
                  height: 38 * 2,
                  child: EditColorListView(note: widget.note),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
