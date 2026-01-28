import 'package:flutter/material.dart';
import '../models/student.dart';

class DashboardPage extends StatelessWidget {
  final List<Student> students;

  const DashboardPage({Key? key, required this.students}) : super(key: key);

  double _average() {
    if (students.isEmpty) return 0.0;
    double sum = 0;
    for (var s in students) sum += s.noteFinale;
    return sum / students.length;
  }

  double _best() {
    if (students.isEmpty) return 0.0;
    double best = students.first.noteFinale;
    for (var s in students) if (s.noteFinale > best) best = s.noteFinale;
    return best;
  }

  double _worst() {
    if (students.isEmpty) return 0.0;
    double worst = students.first.noteFinale;
    for (var s in students) if (s.noteFinale < worst) worst = s.noteFinale;
    return worst;
  }

  int _admitted() => students.where((s) => s.noteFinale >= 10.0).length;
  int _failed() => students.where((s) => s.noteFinale < 10.0).length;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Bienvenue', style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 8),
                  const Text('Résumé rapide des étudiants'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _statCard('Total', students.length.toString()),
              _statCard('Moyenne', _average().toStringAsFixed(2)),
              _statCard('Meilleure', _best().toStringAsFixed(2)),
              _statCard('Plus faible', _worst().toStringAsFixed(2)),
              _statCard('Admis', _admitted().toString()),
              _statCard('Ajournés', _failed().toString()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value) => SizedBox(
    width: 160,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(title),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    ),
  );
}
