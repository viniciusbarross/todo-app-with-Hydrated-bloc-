import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todo/domain/entities/task.dart';

void main() {
  group('TaskEntity Entity', () {
    late TaskEntity task;
    late DateTime createdAt;
    late DateTime dueDate;

    setUp(() {
      createdAt = DateTime(2024, 1, 1, 10);
      dueDate = DateTime(2024, 1, 2, 10);
      task = TaskEntity(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: false,
        priority: TaskPriority.medium,
        createdAt: createdAt,
        dueDate: dueDate,
      );
    });

    test('should create a TaskEntity with all properties', () {
      expect(task.id, '1');
      expect(task.title, 'Test Task');
      expect(task.description, 'Test Description');
      expect(task.isCompleted, false);
      expect(task.priority, TaskPriority.medium);
      expect(task.createdAt, createdAt);
      expect(task.dueDate, dueDate);
      expect(task.completedAt, null);
    });

    test('should support value equality', () {
      final task1 = TaskEntity(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: false,
        priority: TaskPriority.medium,
        createdAt: createdAt,
        dueDate: dueDate,
      );

      final task2 = TaskEntity(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: false,
        priority: TaskPriority.medium,
        createdAt: createdAt,
        dueDate: dueDate,
      );

      expect(task1, equals(task2));
    });

    test('should create a copy with updated fields', () {
      final updatedTask = task.copyWith(
        title: 'Updated Task',
        isCompleted: true,
      );

      expect(updatedTask.id, task.id);
      expect(updatedTask.title, 'Updated Task');
      expect(updatedTask.description, task.description);
      expect(updatedTask.isCompleted, true);
      expect(updatedTask.priority, task.priority);
      expect(updatedTask.createdAt, task.createdAt);
      expect(updatedTask.dueDate, task.dueDate);
    });

    test('should mark TaskEntity as completed', () {
      final completedTask = task.markAsCompleted();

      expect(completedTask.isCompleted, true);
      expect(completedTask.completedAt, isNotNull);
      expect(
        completedTask.completedAt!
            .isBefore(DateTime.now().add(const Duration(seconds: 1))),
        isTrue,
      );
    });

    test('should mark TaskEntity as incomplete', () {
      final completedTask = task.markAsCompleted();
      final incompleteTask = completedTask.markAsIncomplete();

      expect(incompleteTask.isCompleted, false);
      expect(incompleteTask.completedAt, null);
    });

    group('isOverdue', () {
      test('should return false when TaskEntity has no due date', () {
        final taskWithoutDueDate = task.copyWith(clearDueDate: true);
        expect(taskWithoutDueDate.isOverdue, false);
      });

      test('should return false when TaskEntity is completed', () {
        final completedTask = task.copyWith(
          isCompleted: true,
          dueDate: DateTime.now().subtract(const Duration(days: 1)),
        );
        expect(completedTask.isOverdue, false);
      });

      test('should return true when TaskEntity is overdue and not completed',
          () {
        final overdueTask = task.copyWith(
          dueDate: DateTime.now().subtract(const Duration(days: 1)),
          isCompleted: false,
        );
        expect(overdueTask.isOverdue, true);
      });

      test('should return false when TaskEntity is not overdue', () {
        final futureTask = task.copyWith(
          dueDate: DateTime.now().add(const Duration(days: 1)),
          isCompleted: false,
        );
        expect(futureTask.isOverdue, false);
      });
    });

    group('isDueToday', () {
      test('should return false when TaskEntity has no due date', () {
        final taskWithoutDueDate = task.copyWith(clearDueDate: true);
        expect(taskWithoutDueDate.isDueToday, false);
      });

      test('should return true when TaskEntity is due today', () {
        final today = DateTime.now();
        final todayTask = task.copyWith(
          dueDate: DateTime(today.year, today.month, today.day, 23, 59),
        );
        expect(todayTask.isDueToday, true);
      });

      test('should return false when TaskEntity is due tomorrow', () {
        final tomorrow = DateTime.now().add(const Duration(days: 1));
        final tomorrowTask = task.copyWith(dueDate: tomorrow);
        expect(tomorrowTask.isDueToday, false);
      });

      test('should return false when TaskEntity was due yesterday', () {
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        final yesterdayTask = task.copyWith(dueDate: yesterday);
        expect(yesterdayTask.isDueToday, false);
      });
    });

    test('should have proper toString representation', () {
      final taskString = task.toString();
      expect(taskString, contains('Task('));
      expect(taskString, contains('id: 1'));
      expect(taskString, contains('title: Test Task'));
      expect(taskString, contains('isCompleted: false'));
      expect(taskString, contains('priority: TaskPriority.medium'));
    });
  });

  group('TaskPriority', () {
    test('should have correct display names', () {
      expect(TaskPriority.low.displayName, 'Baixa');
      expect(TaskPriority.medium.displayName, 'Média');
      expect(TaskPriority.high.displayName, 'Alta');
      expect(TaskPriority.critical.displayName, 'Crítica');
    });

    test('should have correct color values', () {
      expect(TaskPriority.low.colorValue, 0xFF4CAF50);
      expect(TaskPriority.medium.colorValue, 0xFFFF9800);
      expect(TaskPriority.high.colorValue,
          0xFFF44336); // Corrigido para o valor correto
      expect(TaskPriority.critical.colorValue,
          0xFF9C27B0); // Corrigido para o valor correto
    });

    test('should sort priorities correctly', () {
      final priorities = [
        TaskPriority.low,
        TaskPriority.critical,
        TaskPriority.medium,
        TaskPriority.high,
      ]..sort((a, b) => a.index.compareTo(b.index));

      expect(priorities, [
        TaskPriority.low,
        TaskPriority.medium,
        TaskPriority.high,
        TaskPriority.critical,
      ]);
    });
  });
}
