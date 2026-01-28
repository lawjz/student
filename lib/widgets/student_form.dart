import 'package:flutter/material.dart';
import '../models/student.dart';

Future<Student?> showStudentDialog(BuildContext context, {Student? student}) {
  final _formKey = GlobalKey<FormState>();
  final numeroCtrl = TextEditingController(text: student?.numero ?? '');
  final nomCtrl = TextEditingController(text: student?.nom ?? '');
  final prenomCtrl = TextEditingController(text: student?.prenom ?? '');
  final classeCtrl = TextEditingController(text: student?.classe ?? '');
  final noteCtrl = TextEditingController(
    text: student != null ? student.noteFinale.toString() : '',
  );

  return showDialog<Student?>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(student == null ? 'Ajouter étudiant' : 'Modifier étudiant'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: numeroCtrl,
                decoration: const InputDecoration(labelText: 'Numéro'),
                validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
              ),
              TextFormField(
                controller: nomCtrl,
                decoration: const InputDecoration(labelText: 'Nom'),
                validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
              ),
              TextFormField(
                controller: prenomCtrl,
                decoration: const InputDecoration(labelText: 'Prénom'),
                validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
              ),
              TextFormField(
                controller: classeCtrl,
                decoration: const InputDecoration(labelText: 'Classe'),
                validator: (v) => (v == null || v.isEmpty) ? 'Requis' : null,
              ),
              TextFormField(
                controller: noteCtrl,
                decoration: const InputDecoration(
                  labelText: 'Note finale (sur 20)',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Requis';
                  final n = double.tryParse(v.replaceAll(',', '.'));
                  if (n == null) return 'Nombre invalide';
                  if (n < 0 || n > 20) return 'Doit être entre 0 et 20';
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final s = Student(
                numero: numeroCtrl.text.trim(),
                nom: nomCtrl.text.trim(),
                prenom: prenomCtrl.text.trim(),
                classe: classeCtrl.text.trim(),
                noteFinale: double.parse(noteCtrl.text.replaceAll(',', '.')),
              );
              Navigator.of(context).pop(s);
            }
          },
          child: const Text('Enregistrer'),
        ),
      ],
    ),
  );
}
