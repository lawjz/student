import 'package:flutter/material.dart';

import 'models/student.dart';
import 'widgets/student_form.dart';
import 'widgets/student_list.dart';
import 'widgets/login_page.dart';
import 'widgets/dashboard_page.dart';
import 'widgets/student_dashboard_page.dart';
// notes and all_students pages removed per request

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion Etudiants',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login',
      routes: {
        '/login': (ctx) => const LoginPage(),
        '/home': (ctx) => const HomePage(),
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Student> _students = [];
  int _selectedIndex = 0; // 0: Dashboard, 1: Student Dashboard

  Future<void> _addOrEdit({Student? student, int? index}) async {
    final result = await showStudentDialog(context, student: student);
    if (result == null) return;
    setState(() {
      if (student == null) {
        _students.add(result);
      } else {
        _students[index!] = result;
      }
    });
  }

  void _delete(int index) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer étudiant'),
        content: const Text('Confirmer la suppression de cet étudiant ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _students.removeAt(index));
              Navigator.of(context).pop();
            },
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['Dashboard', 'Étudiant Dashboard'];

    Widget body;
    switch (_selectedIndex) {
      case 1:
        body = StudentDashboardPage(
          students: _students,
          onEdit: (i) => _addOrEdit(student: _students[i], index: i),
          onDelete: (i) => _delete(i),
        );
        break;
      // only dashboard and student dashboard remain
      default:
        body = DashboardPage(students: _students);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_selectedIndex]),
        actions: [
          IconButton(
            tooltip: 'Déconnexion',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Déconnexion'),
                  content: const Text('Voulez-vous vous déconnecter ?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(false),
                      child: const Text('Annuler'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.of(ctx).pop(true),
                      child: const Text('Déconnecter'),
                    ),
                  ],
                ),
              );
              if (ok == true)
                Navigator.of(context).pushReplacementNamed('/login');
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Row(
                children: const [
                  Icon(Icons.school, size: 36),
                  SizedBox(width: 12),
                  Text('Gestion Etudiants', style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text('Dashboard'),
              selected: _selectedIndex == 0,
              onTap: () {
                setState(() => _selectedIndex = 0);
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Étudiant Dashboard'),
              selected: _selectedIndex == 1,
              onTap: () {
                setState(() => _selectedIndex = 1);
                Navigator.of(context).pop();
              },
            ),
            const Spacer(),
            const Divider(),
          ],
        ),
      ),
      body: Padding(padding: const EdgeInsets.all(12.0), child: body),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton(
              onPressed: () => _addOrEdit(),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
