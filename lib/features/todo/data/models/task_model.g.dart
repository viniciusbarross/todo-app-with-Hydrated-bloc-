// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskModelAdapter extends TypeAdapter<TaskModel> {
  @override
  final int typeId = 0;

  @override
  TaskModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TaskModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      isCompleted: fields[3] as bool,
      priority: fields[4] as TaskPriorityHive,
      createdAt: fields[5] as DateTime,
      completedAt: fields[6] as DateTime?,
      dueDate: fields[7] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, TaskModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.isCompleted)
      ..writeByte(4)
      ..write(obj.priority)
      ..writeByte(5)
      ..write(obj.createdAt)
      ..writeByte(6)
      ..write(obj.completedAt)
      ..writeByte(7)
      ..write(obj.dueDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TaskPriorityHiveAdapter extends TypeAdapter<TaskPriorityHive> {
  @override
  final int typeId = 1;

  @override
  TaskPriorityHive read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TaskPriorityHive.low;
      case 1:
        return TaskPriorityHive.medium;
      case 2:
        return TaskPriorityHive.high;
      case 3:
        return TaskPriorityHive.critical;
      default:
        return TaskPriorityHive.low;
    }
  }

  @override
  void write(BinaryWriter writer, TaskPriorityHive obj) {
    switch (obj) {
      case TaskPriorityHive.low:
        writer.writeByte(0);
        break;
      case TaskPriorityHive.medium:
        writer.writeByte(1);
        break;
      case TaskPriorityHive.high:
        writer.writeByte(2);
        break;
      case TaskPriorityHive.critical:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskPriorityHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
