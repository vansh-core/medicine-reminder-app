
import 'package:hive/hive.dart';

part 'medicine_model.g.dart';


@HiveType(typeId: 0)
class MedicineModel {
  
  @HiveField(0)
  final int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String dose;

  @HiveField(3)
  DateTime time;

  @HiveField(4)
  bool isActive;

  MedicineModel({
    required this.id,
    required this.name,
    required this.dose,
    required this.time,
    required this.isActive
  });

}