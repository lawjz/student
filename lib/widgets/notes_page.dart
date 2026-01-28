import 'package:flutter/material.dart';

class NotesPage extends StatelessWidget {
  const NotesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('Notes', style: TextStyle(fontSize: 18)),
              SizedBox(height: 8),
              Text(
                'Section Notes — ici vous pourrez consulter et gérer les notes.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
