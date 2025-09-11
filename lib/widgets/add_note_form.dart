import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:learn_notes_app_flutter/modal/note_modal.dart';
import 'package:learn_notes_app_flutter/cubits/add_note_cubit/add_note_cubit.dart';
import 'colors_listview.dart';
import 'custom_text_fromfield.dart';

class AddNoteForm extends StatefulWidget {
  const AddNoteForm({super.key});

  @override
  State<AddNoteForm> createState() => _NoteFormState();
}

class _NoteFormState extends State<AddNoteForm> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  String? title, subTitle;
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Form(
      autovalidateMode: autoValidateMode,
      key: formKey,
      child: Column(
        children: [
          CustomTextFromField(
            onSaved: (value) {
              title = value;
            },
            horizontal: 12,
            text: 'Title',
          ),
          const SizedBox(height: 20),
          CustomTextFromField(
            onSaved: (value) {
              subTitle = value;
            },
            text: 'Content',
            vertical: 80,
            horizontal: 12,
          ),

          Padding(
            padding: const EdgeInsets.only(
              left: 60,
              bottom: 8,
              top: 12,
              right: 60,
            ),
            child: Container(
              alignment: Alignment.center,
              child: const Text(
                'Pick your Color..',
                style: TextStyle(color: Colors.cyan),
              ),
            ),
          ),
          const SizedBox(height: 38 * 2, child: ColorsListView()),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: BlocBuilder<AddNoteCubit, AddNoteState>(
              builder: (context, state) {
                isLoading = state is AddNoteLoading ? true : false;
                return GestureDetector(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      var currentDate = DateTime.now();
                      var formatDate = DateFormat().add_yMd().format(
                        currentDate,
                      );
                      var noteModal = NoteModal(
                        title: title!,
                        subTitle: subTitle!,
                        date: formatDate,
                        color: Colors.blue.value,
                      );
                      BlocProvider.of<AddNoteCubit>(context).addNote(noteModal);
                    } else {
                      autoValidateMode = AutovalidateMode.always;
                      setState(() {});
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.cyan,
                    ),
                    height: 50,
                    width: MediaQuery.of(context).size.width,
                    alignment: Alignment.center,
                    child:
                        isLoading
                            ? SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Colors.black,
                              ),
                            )
                            : const Text(
                              'Add',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                              ),
                            ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
