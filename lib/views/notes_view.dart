import 'package:flutter/material.dart';

import '../widgets/Note_BottomSheet.dart';
import '../widgets/custom_appbar_body.dart';
import '../widgets/notes_listview.dart';

class NotesView extends StatelessWidget {
  const NotesView({
    super.key,
    required this.isDarkOrBright,
    required this.toggleTheme,
  });

  final bool isDarkOrBright;
  final VoidCallback toggleTheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: isDarkOrBright ? Colors.white : Colors.black,
        onPressed: () {
          showModalBottomSheet(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
            isScrollControlled: true,
            context: context,
            builder: (context) => const AddNoteToBottomSheet(),
          );
        },
        child:
            isDarkOrBright
                ? const Icon(Icons.add, color: Colors.black)
                : const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            CustomAppBarBody(
              isDarkOrBright: isDarkOrBright,
              toggleTheme: toggleTheme,
            ),
            Expanded(child: NotesListView()),
          ],
        ),
      ),
    );
  }
}
