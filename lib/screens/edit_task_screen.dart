import 'package:flutter/material.dart';
import '../services/database_service.dart';

class EditTaskScreen extends StatefulWidget {
  final String docId;
  final String currentTitle;
  final String currentDescription;

  const EditTaskScreen({
    super.key,
    required this.docId,
    required this.currentTitle,
    required this.currentDescription,
  });

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final DatabaseService _db = DatabaseService();
  late TextEditingController _titleController;
  late TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    // Pre-fill the controllers with the task's existing data
    _titleController = TextEditingController(text: widget.currentTitle);
    _descController = TextEditingController(text: widget.currentDescription);
  }

  void _updateTask() async {
    if (_titleController.text.isNotEmpty) {
      await _db.updateTask(
        widget.docId,
        _titleController.text.trim(),
        _descController.text.trim(),
      );
      if (mounted) Navigator.pop(context); // Go back to the task list
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Task')),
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
              onPressed: _updateTask, 
              child: const Text('Update Task'),
            ),
          ],
        ),
      ),
    );
  }
}