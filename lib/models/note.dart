import 'package:isar/isar.dart';

part 'note.g.dart';

@Collection()
class Note {
  // auto increment id
  Id id = Isar.autoIncrement;

  // note fields
  late String title;
  late String content;

  @Index()
  late DateTime createdAt;
}
