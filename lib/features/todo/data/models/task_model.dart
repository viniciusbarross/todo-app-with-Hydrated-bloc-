import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

import '../../domain/entities/task.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends Equatable {
  const TaskModel({
    @HiveField(0) required this.id,
    @HiveField(1) required this.title,
    @HiveField(2) required this.description,
    @HiveField(3) required this.isCompleted,
    @HiveField(4) required this.priority,
    @HiveField(5) required this.createdAt,
    @HiveField(6) this.completedAt,
    @HiveField(7) this.dueDate,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) => TaskModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        isCompleted: json['isCompleted'] as bool,
        priority: TaskPriorityHive.values[json['priority'] as int],
        createdAt: DateTime.parse(json['createdAt'] as String),
        completedAt: json['completedAt'] != null
            ? DateTime.parse(json['completedAt'] as String)
            : null,
        dueDate: json['dueDate'] != null
            ? DateTime.parse(json['dueDate'] as String)
            : null,
      );

  factory TaskModel.fromEntity(TaskEntity task) => TaskModel(
        id: task.id,
        title: task.title,
        description: task.description,
        isCompleted: task.isCompleted,
        priority: TaskPriorityHive.fromTaskPriority(task.priority),
        createdAt: task.createdAt,
        completedAt: task.completedAt,
        dueDate: task.dueDate,
      );

  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String description;
  @HiveField(3)
  final bool isCompleted;
  @HiveField(4)
  final TaskPriorityHive priority;
  @HiveField(5)
  final DateTime createdAt;
  @HiveField(6)
  final DateTime? completedAt;
  @HiveField(7)
  final DateTime? dueDate;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'isCompleted': isCompleted,
        'priority': priority.toTaskPriority().index,
        'createdAt': createdAt.toIso8601String(),
        'completedAt': completedAt?.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
      };

  TaskEntity toEntity() => TaskEntity(
        id: id,
        title: title,
        description: description,
        isCompleted: isCompleted,
        priority: priority.toTaskPriority(),
        createdAt: createdAt,
        completedAt: completedAt,
        dueDate: dueDate,
      );

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        isCompleted,
        priority,
        createdAt,
        completedAt,
        dueDate,
      ];
}

@HiveType(typeId: 1)
enum TaskPriorityHive {
  @HiveField(0)
  low,
  @HiveField(1)
  medium,
  @HiveField(2)
  high,
  @HiveField(3)
  critical;

  static TaskPriorityHive fromTaskPriority(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return TaskPriorityHive.low;
      case TaskPriority.medium:
        return TaskPriorityHive.medium;
      case TaskPriority.high:
        return TaskPriorityHive.high;
      case TaskPriority.critical:
        return TaskPriorityHive.critical;
    }
  }

  TaskPriority toTaskPriority() {
    switch (this) {
      case TaskPriorityHive.low:
        return TaskPriority.low;
      case TaskPriorityHive.medium:
        return TaskPriority.medium;
      case TaskPriorityHive.high:
        return TaskPriority.high;
      case TaskPriorityHive.critical:
        return TaskPriority.critical;
    }
  }
}
