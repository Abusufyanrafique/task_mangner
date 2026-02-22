class Task {
  String title;
  bool isCompleted;
  DateTime createdAt;

  Task({
    required this.title,
    required this.isCompleted,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        "title": title,
        "isCompleted": isCompleted,
        "createdAt": createdAt.toIso8601String(),
      };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        title: json["title"],
        isCompleted: json["isCompleted"],
        createdAt: DateTime.parse(json["createdAt"]),
      );
}