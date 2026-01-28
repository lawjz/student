import 'package:flutter/material.dart';
import '../models/student.dart';
import 'student_list.dart';

class StudentDashboardPage extends StatelessWidget {
  final List<Student> students;
  final void Function(int) onEdit;
  final void Function(int) onDelete;

  const StudentDashboardPage({
    Key? key,
    required this.students,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Étudiant Dashboard', style: TextStyle(fontSize: 18)),
                SizedBox(height: 8),
                Text('Statistiques détaillées et aperçu des étudiants'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: StudentList(
            students: students,
            onEdit: onEdit,
            onDelete: onDelete,
          ),
        ),
      ],
    );
  }
}
