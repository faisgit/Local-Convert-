import 'package:hive/hive.dart';

part 'history_item.g.dart';


@HiveType(typeId: 0)
class HistoryItem extends HiveObject{
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String fileName;
  @HiveField(2)
  final String fileType;
  @HiveField(3)
  final String filePath;
  @HiveField(4)
  final DateTime timestamp;
  @HiveField(5)
  final String operation;
  @HiveField(6)
  final int fileSize;


  HistoryItem({
    required this.id,
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.timestamp,
    required this.operation,
    required this.fileSize,
  });
}