import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  final CollectionReference _tasksCollection = 
      FirebaseFirestore.instance.collection('tasks');

  // 1. CREATE: Add a new task linked to the logged-in user's ID
  Future<void> addTask(String title, String description, String userId) async {
    await _tasksCollection.add({
      'userId': userId, // Ties the task to this specific user
      'title': title,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(), // Firebase server timestamp
    });
  }

  // 2. READ: Stream of tasks ONLY belonging to the logged-in user
  Stream<QuerySnapshot> getTasks(String userId) {
    return _tasksCollection
        .where('userId', isEqualTo: userId) // Row-level privacy filter
        .snapshots();
  }

  // 3. UPDATE: Edit an existing task's title and description
  Future<void> updateTask(String docId, String title, String description) async {
    await _tasksCollection.doc(docId).update({
      'title': title,
      'description': description,
    });
  }

  // 4. DELETE: Remove a task by its document ID
  Future<void> deleteTask(String docId) async {
    await _tasksCollection.doc(docId).delete();
  }
}