import 'package:flutter/material.dart';
import '../services/database_service.dart';

class AddTaskScreen extends StatefulWidget {
  final String userId;
  const AddTaskScreen({super.key, required this.userId});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final DatabaseService _db = DatabaseService();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  void _saveTask() async {
    if (_titleController.text.isNotEmpty) {
      await _db.addTask(
        _titleController.text.trim(),
        _descController.text.trim(),
        widget.userId,
      );
      if (mounted) Navigator.pop(context); // Go back to the task list
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Task')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController, 
              decoration: const InputDecoration(labelText: 'Task Title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController, 
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveTask, 
              child: const Text('Save Task'),
            ),
          ],
        ),
      ),
    );
  }
}