
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_notes_app_flutter/cubits/add_note_cubit/add_note_cubit.dart';
import 'package:learn_notes_app_flutter/cubits/note_cubit/note_cubit.dart';
import 'add_note_form.dart';

class AddNoteToBottomSheet extends StatelessWidget {
  const AddNoteToBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddNoteCubit(),
      child: Container(
        padding: EdgeInsets.all(24),

        child: BlocConsumer<AddNoteCubit, AddNoteState>(
          listener: (context, state) {
            if (state is AddNoteSuccess) {
              BlocProvider.of<NoteCubit>(context).fetchAllNotes();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Note Add successfully'),
                  duration: Duration(seconds: 2),
                ),
              );
            }
            if (state is AddNoteFailure) {
            print(
                'Failure '
                '${state.errMassage}',
              );
            }
          },
          builder: (context, state) {
            return AbsorbPointer(
              absorbing: state is AddNoteLoading ? true : false,
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: const SingleChildScrollView(child: AddNoteForm()),
              ),
            );
          },
        ),
      ),
    );
  }
}
