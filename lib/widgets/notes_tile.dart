import 'package:flutter/material.dart';

class NotesTile extends StatelessWidget {
  final String title;
  final String date;
  final void Function()? onDelete;
  final void Function()? onTap;
  const NotesTile({
    super.key,
    required this.title,
    required this.date,
    required this.onDelete,
    required this.onTap,
  });
  //I need to require the note data here later
  //I need to add onTap to navigate to read/edit note page

  @override
  Widget build(BuildContext context) {
    //get color scheme
    final cs = Theme.of(context).colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 25.0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: cs.onPrimary.withValues(alpha: 0.4),
            width: 0.5,
          ),
        ),
      ),
      child: ListTile(
        onTap: onTap,
        tileColor: cs.primary,
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: cs.onPrimary,
            fontSize: 22,
          ),
        ),
        subtitle: Text(
          date,
          style: TextStyle(color: cs.onPrimary.withValues(alpha: 0.6)),
        ),
        trailing: IconButton(
          onPressed: onDelete,
          icon: Icon(Icons.delete, color: cs.onPrimary.withValues(alpha: 0.5)),
        ),
      ),
    );
  }
}
