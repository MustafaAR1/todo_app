class Task {
  final String id;
  final String title;

  Task({required this.id, required this.title});

  Task copyWith({String? id, String? title}) {
    return Task(id: id ?? this.id, title: title ?? this.title);
  }
}
