import 'package:flutter/material.dart';

class NoteCard extends StatelessWidget {
  final String title;
  final String preview;
  
  const NoteCard({super.key, required this.title, required this.preview});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.only(left: 8.0, top: 2.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title),
            Text(preview),
          ],
        ),
    );
  }
}