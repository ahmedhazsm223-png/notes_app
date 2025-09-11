import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_notes_app_flutter/cubits/add_note_cubit/add_note_cubit.dart';

import '../constants.dart';

class ColorsListView extends StatefulWidget {
  const ColorsListView({super.key});

  @override
  State<ColorsListView> createState() => _ColorsListViewState();
}

class _ColorsListViewState extends State<ColorsListView> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: kColor.length,
      itemBuilder:
          (context, i) => GestureDetector(
            onTap: () {
              currentIndex = i;
              BlocProvider.of<AddNoteCubit>(context).color = kColor[i];
              setState(() {});
            },
            child: ColorItem(color: kColor[i], isActive: currentIndex == i),
          ),
    );
  }
}

class ColorItem extends StatelessWidget {
  final Color color;
  final bool isActive;
  const ColorItem({super.key, required this.color, required this.isActive});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child:
          isActive
              ? CircleAvatar(
                backgroundColor: Colors.white,
                radius: 40,
                child: CircleAvatar(backgroundColor: color, radius: 36),
              )
              : CircleAvatar(backgroundColor: color, radius: 38),
    );
  }
}
