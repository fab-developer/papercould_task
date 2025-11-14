class TaskModel {
  int? id;
  String? title;
  String? description;
  bool? isCompleted;
  DateTime? dueDate;

  TaskModel({
    this.id,
    this.title,
    this.description,
    this.isCompleted = false,
    this.dueDate,
  });

  TaskModel.fromMap(Map<String, dynamic> map) {
    id = map['id'];
    title = map['title'];
    description = map['description'];
    isCompleted = map['isCompleted'] == 1;
    dueDate = map['dueDate'] != null ? DateTime.parse(map['dueDate']) : null;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted! ? 1 : 0,
      'dueDate': dueDate.toString().split(' ')[0],
    };
  }
}
