class Task {
  String title;
  bool isCompleted;
  DateTime createdAt;
  DateTime? dueDate;
  String priority;
  bool isPinned;

  Task({
    required this.title,
    required this.createdAt,
    this.isCompleted = false,
    this.dueDate,
    this.priority = "medium",
    this.isPinned = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      isCompleted: json['isCompleted'],
      createdAt: DateTime.parse(json['createdAt']),
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'])
          : null,
      priority: json['priority'] ?? "medium",
      isPinned: json['isPinned'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'priority': priority,
      'isPinned': isPinned,
    };
  }
}