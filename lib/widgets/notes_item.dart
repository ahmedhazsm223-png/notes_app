import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_notes_app_flutter/cubits/note_cubit/note_cubit.dart';
import 'package:learn_notes_app_flutter/widgets/note_edit_view_body.dart';
import '../modal/note_modal.dart';

class NotesItem extends StatelessWidget {
  const NotesItem({super.key, required this.note});
  final NoteModal note;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NoteEditViewBody(
            note: note,
          )),
        );
      },
      child: Container(
        padding: EdgeInsets.only(bottom: 24, top: 24, left: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color:Color(note.color)
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ListTile(
              title: Text(
                note.title,
                style: TextStyle(color: Colors.black, fontSize: 24),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 24),
                child: Text(
                 note.subTitle,
                  style: TextStyle(
                    color: Colors.black.withOpacity(.5),
                    fontSize: 20,
                  ),
                ),
              ),
              trailing: IconButton(
                padding: EdgeInsets.only(left: 24, bottom: 34),
                onPressed: () {
                  note.delete ();
                  BlocProvider.of<NoteCubit>(context).fetchAllNotes();

                },
                icon: Icon(Icons.delete, color: Colors.black, size: 26),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 24),
              child: Text(
               note.date,
                style: TextStyle(
                  color: Colors.black.withOpacity(.5),
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


