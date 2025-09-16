import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todo/data/models/task_model.dart';
import 'package:todo_app/features/todo/domain/entities/task.dart';

void main() {
  group('TaskModel', () {
    late TaskModel taskModel;
    late TaskEntity taskEntity;
    late DateTime createdAt;
    late DateTime completedAt;
    late DateTime dueDate;

    setUp(() {
      createdAt = DateTime(2024, 1, 1, 10);
      completedAt = DateTime(2024, 1, 2, 15, 30);
      dueDate = DateTime(2024, 1, 3, 18);

      taskModel = TaskModel(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: true,
        priority: TaskPriorityHive.high,
        createdAt: createdAt,
        completedAt: completedAt,
        dueDate: dueDate,
      );

      taskEntity = TaskEntity(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: true,
        priority: TaskPriority.high,
        createdAt: createdAt,
        completedAt: completedAt,
        dueDate: dueDate,
      );
    });

    test('should correctly convert to a TaskEntity and be equal to it', () {
      expect(taskModel.toEntity(), equals(taskEntity));
    });

    test('should create TaskModel from TaskEntity entity', () {
      final taskEntityForFromEntity = TaskEntity(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: true,
        priority: TaskPriority.high,
        createdAt: createdAt,
        completedAt: completedAt,
        dueDate: dueDate,
      );

      final model = TaskModel.fromEntity(taskEntityForFromEntity);

      expect(model.id, taskEntityForFromEntity.id);
      expect(model.title, taskEntityForFromEntity.title);
      expect(model.description, taskEntityForFromEntity.description);
      expect(model.isCompleted, taskEntityForFromEntity.isCompleted);
      expect(model.priority,
          TaskPriorityHive.fromTaskPriority(taskEntityForFromEntity.priority));
      expect(model.createdAt, taskEntityForFromEntity.createdAt);
      expect(model.completedAt, taskEntityForFromEntity.completedAt);
      expect(model.dueDate, taskEntityForFromEntity.dueDate);
    });

    test('should convert to TaskEntity entity', () {
      final entity = taskModel.toEntity();

      expect(entity, isA<TaskEntity>());
      expect(entity.id, taskModel.id);
      expect(entity.title, taskModel.title);
      expect(entity.description, taskModel.description);
      expect(entity.isCompleted, taskModel.isCompleted);
      expect(entity.priority, taskModel.priority.toTaskPriority());
      expect(entity.createdAt, taskModel.createdAt);
      expect(entity.completedAt, taskModel.completedAt);
      expect(entity.dueDate, taskModel.dueDate);
    });

    group('JSON serialization', () {
      final jsonMap = <String, dynamic>{
        'id': '1',
        'title': 'Test Task',
        'description': 'Test Description',
        'isCompleted': true,
        'priority': 2, // TaskPriority.high.index
        'createdAt': '2024-01-01T10:00:00.000',
        'completedAt': '2024-01-02T15:30:00.000',
        'dueDate': '2024-01-03T18:00:00.000',
      };

      test('should create TaskModel from JSON', () {
        final model = TaskModel.fromJson(jsonMap);

        expect(model.id, '1');
        expect(model.title, 'Test Task');
        expect(model.description, 'Test Description');
        expect(model.isCompleted, true);
        expect(model.priority, TaskPriorityHive.high);
        expect(model.createdAt, DateTime(2024, 1, 1, 10));
        expect(model.completedAt, DateTime(2024, 1, 2, 15, 30));
        expect(model.dueDate, DateTime(2024, 1, 3, 18));
      });

      test('should convert TaskModel to JSON', () {
        final json = taskModel.toJson();

        expect(json['id'], '1');
        expect(json['title'], 'Test Task');
        expect(json['description'], 'Test Description');
        expect(json['isCompleted'], true);
        expect(json['priority'], TaskPriority.high.index);
        expect(json['createdAt'], '2024-01-01T10:00:00.000');
        expect(json['completedAt'], '2024-01-02T15:30:00.000');
        expect(json['dueDate'], '2024-01-03T18:00:00.000');
      });

      test('should handle null values in JSON', () {
        final jsonWithNulls = {
          'id': '1',
          'title': 'Test Task',
          'description': 'Test Description',
          'isCompleted': false,
          'priority': 1, // TaskPriority.medium.index
          'createdAt': '2024-01-01T10:00:00.000',
          'completedAt': null,
          'dueDate': null,
        };

        final model = TaskModel.fromJson(jsonWithNulls);

        expect(model.id, '1');
        expect(model.title, 'Test Task');
        expect(model.description, 'Test Description');
        expect(model.isCompleted, false);
        expect(model.priority, TaskPriorityHive.medium);
        expect(model.createdAt, DateTime(2024, 1, 1, 10));
        expect(model.completedAt, null);
        expect(model.dueDate, null);
      });

      test('should convert to JSON with null values', () {
        final modelWithNulls = TaskModel(
          id: '1',
          title: 'Test Task',
          description: 'Test Description',
          isCompleted: false,
          priority: TaskPriorityHive.medium,
          createdAt: DateTime(2024, 1, 1, 10),
        );

        final json = modelWithNulls.toJson();

        expect(json['id'], '1');
        expect(json['title'], 'Test Task');
        expect(json['description'], 'Test Description');
        expect(json['isCompleted'], false);
        expect(json['priority'], TaskPriority.medium.index);
        expect(json['createdAt'], '2024-01-01T10:00:00.000');
        expect(json['completedAt'], null);
        expect(json['dueDate'], null);
      });

      test('should be serializable to JSON string', () {
        final jsonString = json.encode(taskModel.toJson());
        final decodedJson = json.decode(jsonString) as Map<String, dynamic>;
        final recreatedModel = TaskModel.fromJson(decodedJson);

        expect(recreatedModel.id, taskModel.id);
        expect(recreatedModel.title, taskModel.title);
        expect(recreatedModel.description, taskModel.description);
        expect(recreatedModel.isCompleted, taskModel.isCompleted);
        expect(recreatedModel.priority, taskModel.priority);
        expect(recreatedModel.createdAt, taskModel.createdAt);
        expect(recreatedModel.completedAt, taskModel.completedAt);
        expect(recreatedModel.dueDate, taskModel.dueDate);
      });
    });

    test('should support value equality', () {
      final model1 = TaskModel(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: true,
        priority: TaskPriorityHive.high,
        createdAt: createdAt,
        completedAt: completedAt,
        dueDate: dueDate,
      );

      final model2 = TaskModel(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: true,
        priority: TaskPriorityHive.high,
        createdAt: createdAt,
        completedAt: completedAt,
        dueDate: dueDate,
      );

      expect(model1, equals(model2));
    });
  });

  group('TaskPriorityHive', () {});
}
