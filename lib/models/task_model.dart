import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  TaskModel({
    required this.id,
    required this.title,
    required this.isDone,
    required this.createdAt,
  });

  final String id;
  final String title;
  final bool isDone;
  final DateTime createdAt;

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'isDone': isDone,
      'timestamp': Timestamp.fromDate(createdAt),
    };
  }

  factory TaskModel.fromDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final timestamp = data['timestamp'] as Timestamp?;
    return TaskModel(
      id: doc.id,
      title: data['title'] as String? ?? '',
      isDone: data['isDone'] as bool? ?? false,
      createdAt: timestamp?.toDate() ?? DateTime.now(),
    );
  }
}
