import 'dart:io';

import 'package:hive/hive.dart';
part 'meeting_model.g.dart';

@HiveType(typeId: 0)
class MeetingModel {
  @HiveField(0)
  final String title;
  @HiveField(1)
  final String date;
  @HiveField(2)
  final String startTime;
  @HiveField(3)
  final String endTime;
  @HiveField(4)
  final String description;
  @HiveField(5)
  final String imagePath;

  MeetingModel(
    this.title,
    this.date,
    this.startTime,
    this.endTime,
    this.description,
    this.imagePath,
  );
}
