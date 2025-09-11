

import 'package:hive/hive.dart';
part 'note_modal.g.dart';
@HiveType(typeId: 0)
class NoteModal extends  HiveObject{//=> اختياري
 @HiveField(0)
   String title;
 @HiveField(1)
   String subTitle;
 @HiveField(2)
  final String date;
 @HiveField(3)
   int color;

  NoteModal({
    required this.title,
    required this.subTitle,
    required this.date,
    required this.color,
  });
}
// flutter packages pub run build_runner build => in terminal