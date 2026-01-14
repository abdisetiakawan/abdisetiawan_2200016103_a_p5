import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/task_model.dart';

class FirestoreService {
  FirestoreService(this.userId);

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String userId;

  CollectionReference<Map<String, dynamic>> get _taskCollection =>
      _db.collection('users').doc(userId).collection('tasks');

  Stream<List<TaskModel>> streamTasks() {
    return _taskCollection
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(TaskModel.fromDocument).toList());
  }

  Future<void> addTask(String title) async {
    if (title.trim().isEmpty) return;

    try {
      await _taskCollection.add({
        'title': title.trim(),
        'isDone': false,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'Gagal menambah task: $e';
    }
  }

  Future<void> toggleTask(String taskId, bool isDone) async {
    try {
      await _taskCollection.doc(taskId).update({'isDone': !isDone});
    } catch (e) {
      throw 'Gagal memperbarui task: $e';
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _taskCollection.doc(taskId).delete();
    } catch (e) {
      throw 'Gagal menghapus task: $e';
    }
  }
}
