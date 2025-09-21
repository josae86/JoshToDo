// class Task {
//   final String title;
//   final String description;
//   bool isDone;
//
//   Task({required this.title,  required this.description, this.isDone = false});
// }



import 'dart:convert';

class Task {
  final String title;
  final String description;
  bool isDone;

  Task({
    required this.title,
    required this.description,
    this.isDone = false,
  });

  /// Convert Task to Map (for JSON)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'isDone': isDone,
    };
  }

  /// Create Task from Map (from JSON)
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      isDone: map['isDone'] ?? false,
    );
  }

  /// Convert Task to JSON String
  String toJson() => json.encode(toMap());

  /// Create Task from JSON String
  factory Task.fromJson(String source) => Task.fromMap(json.decode(source));
}
