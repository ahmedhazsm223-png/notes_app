import 'package:flutter/material.dart';

import '../constants.dart';
import '../modal/note_modal.dart';
import 'colors_listview.dart';

class EditColorListView extends StatefulWidget {
  const EditColorListView({super.key, required this.note});
  final NoteModal note;
  @override
  State<EditColorListView> createState() => _EditColorListViewState();
}

class _EditColorListViewState extends State<EditColorListView> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = kColor.indexWhere((c) => c.value == widget.note.color);
    if (currentIndex == -1) {
      currentIndex = 0;
    }
  }
@override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: kColor.length,
      itemBuilder:
          (context, i) => GestureDetector(
            onTap: () {
              currentIndex = i;
              widget.note.color = kColor[i].value;
              setState(() {});
            },
            child: ColorItem(color: kColor[i], isActive: currentIndex == i),
          ),
    );
  }
}
