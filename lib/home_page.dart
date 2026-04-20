import 'package:flutter/material.dart';
import 'task.dart';
import 'add_task_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Local state untuk menyimpan daftar tugas
  final List<Task> _tasks = [
    Task(
      title: 'Mengerjakan Tugas Flutter', 
      description: 'Menyelesaikan modul navigasi, form, dan validasi.'
    ),
    Task(
      title: 'Belajar State Management', 
      description: 'Memahami cara kerja setState pada Flutter.'
    ),
  ];

  // Fungsi untuk navigasi ke halaman tambah tugas
  void _goToAddTask() async {
    final Task? result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskPage()),
    );

    // Jika user menyimpan tugas baru, update UI menggunakan setState
    if (result != null) {
      setState(() {
        _tasks.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My To-Do List'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: _tasks.isEmpty
          ? const Center(
              child: Text(
                'Belum ada tugas.\nKlik tombol + untuk menambah.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20, 
                      vertical: 5
                    ),
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blueAccent,
                      child: Icon(Icons.check_circle_outline, color: Colors.white),
                    ),
                    title: Text(
                      _tasks[index].title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: const Text('Ketuk untuk melihat detail'),
                    trailing: const Icon(Icons.chevron_right, color: Colors.blueAccent),
                    onTap: () {
                      // Navigasi ke halaman detail
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(task: _tasks[index]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddTask,
        backgroundColor: Colors.blueAccent,
        tooltip: 'Tambah Tugas',
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}
