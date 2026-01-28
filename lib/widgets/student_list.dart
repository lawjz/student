import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentList extends StatefulWidget {
  final List<Student> students;
  final void Function(int) onEdit;
  final void Function(int) onDelete;

  const StudentList({
    Key? key,
    required this.students,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  State<StudentList> createState() => _StudentListState();
}

class _StudentListState extends State<StudentList> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  List<Student> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return widget.students;
    return widget.students.where((s) {
      final numero = s.numero.toLowerCase();
      final nom = s.nom.toLowerCase();
      final prenom = s.prenom.toLowerCase();
      return numero.contains(q) || nom.contains(q) || prenom.contains(q);
    }).toList();
  }

  double _average(List<Student> list) {
    if (list.isEmpty) return 0.0;
    double sum = 0;
    for (var s in list) sum += s.noteFinale;
    return sum / list.length;
  }

  double _best(List<Student> list) {
    if (list.isEmpty) return 0.0;
    double best = list.first.noteFinale;
    for (var s in list) if (s.noteFinale > best) best = s.noteFinale;
    return best;
  }

  double _worst(List<Student> list) {
    if (list.isEmpty) return 0.0;
    double worst = list.first.noteFinale;
    for (var s in list) if (s.noteFinale < worst) worst = s.noteFinale;
    return worst;
  }

  int _admitted(List<Student> list) {
    int c = 0;
    for (var s in list) if (s.noteFinale >= 10.0) c++;
    return c;
  }

  int _failed(List<Student> list) {
    int c = 0;
    for (var s in list) if (s.noteFinale < 10.0) c++;
    return c;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: 'Recherche par numéro ou nom',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
              border: const OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('Moyenne'),
                    Text(_average(filtered).toStringAsFixed(2)),
                  ],
                ),
                Column(
                  children: [
                    const Text('Meilleure note'),
                    Text(_best(filtered).toStringAsFixed(2)),
                  ],
                ),
                Column(
                  children: [
                    const Text('Plus faible note'),
                    Text(_worst(filtered).toStringAsFixed(2)),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('Admis (≥ 10)'),
                    Text(_admitted(filtered).toString()),
                  ],
                ),
                Column(
                  children: [
                    const Text('Ajournés (< 10)'),
                    Text(_failed(filtered).toString()),
                  ],
                ),
                Column(
                  children: [
                    const Text('Total'),
                    Text(filtered.length.toString()),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: filtered.isEmpty
              ? const Center(child: Text('Aucun étudiant correspondant.'))
              : ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final s = filtered[i];
                    final originalIndex = widget.students.indexOf(s);
                    return Card(
                      child: ListTile(
                        title: Text('${s.nom} ${s.prenom}'),
                        subtitle: Text(
                          'Num: ${s.numero} • Classe: ${s.classe} • Note: ${s.noteFinale.toStringAsFixed(2)}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () => widget.onEdit(originalIndex),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => widget.onDelete(originalIndex),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
