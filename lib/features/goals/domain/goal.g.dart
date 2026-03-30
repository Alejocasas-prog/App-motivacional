// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GoalAdapter extends TypeAdapter<Goal> {
  @override
  final int typeId = 0;

  @override
  Goal read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Goal(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String?,
      frequency: fields[3] as GoalFrequency,
      notificationTimes: (fields[4] as List).cast<String>(),
      category: fields[5] as GoalCategory,
      createdAt: fields[6] as DateTime,
      isActive: fields[7] as bool? ?? true,
      completionCount: fields[8] as int? ?? 0,
      currentStreak: fields[9] as int? ?? 0,
      lastCompletedAt: fields[10] as DateTime?,
      completedDates: (fields[11] as List?)?.cast<String>() ?? const [],
    );
  }

  @override
  void write(BinaryWriter writer, Goal obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.frequency)
      ..writeByte(4)
      ..write(obj.notificationTimes)
      ..writeByte(5)
      ..write(obj.category)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.isActive)
      ..writeByte(8)
      ..write(obj.completionCount)
      ..writeByte(9)
      ..write(obj.currentStreak)
      ..writeByte(10)
      ..write(obj.lastCompletedAt)
      ..writeByte(11)
      ..write(obj.completedDates);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GoalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GoalFrequencyAdapter extends TypeAdapter<GoalFrequency> {
  @override
  final int typeId = 1;

  @override
  GoalFrequency read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return GoalFrequency.daily;
      case 1:
        return GoalFrequency.weekly;
      case 2:
        return GoalFrequency.custom;
      default:
        return GoalFrequency.daily;
    }
  }

  @override
  void write(BinaryWriter writer, GoalFrequency obj) {
    switch (obj) {
      case GoalFrequency.daily:
        writer.writeByte(0);
        break;
      case GoalFrequency.weekly:
        writer.writeByte(1);
        break;
      case GoalFrequency.custom:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GoalFrequencyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GoalCategoryAdapter extends TypeAdapter<GoalCategory> {
  @override
  final int typeId = 2;

  @override
  GoalCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return GoalCategory.discipline;
      case 1:
        return GoalCategory.study;
      case 2:
        return GoalCategory.focus;
      case 3:
        return GoalCategory.success;
      case 4:
        return GoalCategory.health;
      case 5:
        return GoalCategory.personal;
      default:
        return GoalCategory.personal;
    }
  }

  @override
  void write(BinaryWriter writer, GoalCategory obj) {
    switch (obj) {
      case GoalCategory.discipline:
        writer.writeByte(0);
        break;
      case GoalCategory.study:
        writer.writeByte(1);
        break;
      case GoalCategory.focus:
        writer.writeByte(2);
        break;
      case GoalCategory.success:
        writer.writeByte(3);
        break;
      case GoalCategory.health:
        writer.writeByte(4);
        break;
      case GoalCategory.personal:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GoalCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
