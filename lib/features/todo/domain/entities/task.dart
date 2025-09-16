import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../generated/l10n/app_localizations.dart';

class TaskEntity extends Equatable {
  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.priority,
    required this.createdAt,
    this.completedAt,
    this.dueDate,
  });

  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final TaskPriority priority;
  final DateTime createdAt;
  final DateTime? completedAt;
  final DateTime? dueDate;

  TaskEntity copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    TaskPriority? priority,
    DateTime? createdAt,
    DateTime? completedAt,
    DateTime? dueDate,
    bool clearCompletedAt = false,
    bool clearDueDate = false,
  }) =>
      TaskEntity(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        isCompleted: isCompleted ?? this.isCompleted,
        priority: priority ?? this.priority,
        createdAt: createdAt ?? this.createdAt,
        completedAt:
            clearCompletedAt ? null : (completedAt ?? this.completedAt),
        dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      );

  TaskEntity markAsCompleted() => copyWith(
        isCompleted: true,
        completedAt: DateTime.now(),
      );

  TaskEntity markAsIncomplete() => copyWith(
        isCompleted: false,
        clearCompletedAt: true,
      );

  bool get isOverdue {
    if (dueDate == null || isCompleted) {
      return false;
    }
    return DateTime.now().isAfter(dueDate!);
  }

  bool get isDueToday {
    if (dueDate == null) {
      return false;
    }
    final now = DateTime.now();
    final due = dueDate!;
    return now.year == due.year && now.month == due.month && now.day == due.day;
  }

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

  @override
  String toString() =>
      'Task(id: $id, title: $title, isCompleted: $isCompleted, '
      'priority: $priority, createdAt: $createdAt)';
}

enum TaskPriority {
  low,
  medium,
  high,
  critical;

  String get displayName {
    switch (this) {
      case TaskPriority.low:
        return 'Baixa';
      case TaskPriority.medium:
        return 'Média';
      case TaskPriority.high:
        return 'Alta';
      case TaskPriority.critical:
        return 'Crítica';
    }
  }

  String getLocalizedName(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) {
      return displayName;
    }

    switch (this) {
      case TaskPriority.low:
        return l10n.priorityLow;
      case TaskPriority.medium:
        return l10n.priorityMedium;
      case TaskPriority.high:
        return l10n.priorityHigh;
      case TaskPriority.critical:
        return l10n.priorityCritical;
    }
  }

  Color get color {
    switch (this) {
      case TaskPriority.low:
        return Colors.green;
      case TaskPriority.medium:
        return Colors.orange;
      case TaskPriority.high:
        return Colors.red;
      case TaskPriority.critical:
        return Colors.purple;
    }
  }

  int get colorValue {
    switch (this) {
      case TaskPriority.low:
        return 0xFF4CAF50;
      case TaskPriority.medium:
        return 0xFFFF9800;
      case TaskPriority.high:
        return 0xFFF44336;
      case TaskPriority.critical:
        return 0xFF9C27B0;
    }
  }
}
