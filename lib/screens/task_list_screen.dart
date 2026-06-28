import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/auth_services.dart';
import '../services/database_service.dart';
import 'login_screen.dart';
import 'add_task_screen.dart';
import 'edit_task_screen.dart';

class TaskListScreen extends StatelessWidget {
  final String userId;
TaskListScreen({super.key, required this.userId});

  final AuthService _auth = AuthService();
  final DatabaseService _db = DatabaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _auth.signOut();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _db.getTasks(userId), // Filters by user ID automatically
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No tasks found. Add some!'));
          }

          final tasks = snapshot.data!.docs;

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              var taskDoc = tasks[index];
              var taskData = taskDoc.data() as Map<String, dynamic>;
              String docId = taskDoc.id;

String formattedDate = '';
if (taskData['createdAt'] != null) {
  Timestamp timestamp = taskData['createdAt'] as Timestamp;
  DateTime dateTime = timestamp.toDate();
  // Formats to: YYYY-MM-DD HH:MM
  formattedDate = "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
}

return ListTile(
  title: Text(taskData['title'] ?? ''),
  // 2. Use a Column in the subtitle to stack the description and time
  subtitle: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(taskData['description'] ?? ''),
      const SizedBox(height: 4), // Small spacing gap
      Text(
        formattedDate,
        style: const TextStyle(fontSize: 12, color: Colors.grey), // Stylized smaller text
      ),
    ],
  ),
  trailing: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      // Edit Button
      IconButton(
        icon: const Icon(Icons.edit, color: Colors.blue),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditTaskScreen(
                docId: docId,
                currentTitle: taskData['title'] ?? '',
                currentDescription: taskData['description'] ?? '',
              ),
            ),
          );
        },
      ),
      // Delete Button
      IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () async {
          await _db.deleteTask(docId);
        },
      ),
    ],
  ),
);

            },
          );
          
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTaskScreen(userId: userId),
            ),
          );
        },
      ),
    );
  }
}