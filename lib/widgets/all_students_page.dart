import 'package:flutter/material.dart';
import '../models/student.dart';
import 'student_list.dart';

class AllStudentsPage extends StatelessWidget {
  final List<Student> students;
  final void Function(int) onEdit;
  final void Function(int) onDelete;

  const AllStudentsPage({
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
        const SizedBox(height: 4),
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
