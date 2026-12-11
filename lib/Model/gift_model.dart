import 'package:hive/hive.dart';

part 'gift_model.g.dart';

@HiveType(typeId: 2)
class GiftModel {
  @HiveField(0)
  final String image;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String person;

  @HiveField(3)
  final String price;

  @HiveField(4)
  final String status;

  @HiveField(5)
  final DateTime? giftDate;

  @HiveField(6)
  final String? reminderTime;

  @HiveField(7)
  final String description;

  // Unique ID of the user who owns this gift
  @HiveField(8)
  final int? userId;

  GiftModel({
    required this.image,
    required this.name,
    required this.person,
    required this.price,
    required this.status,
    this.giftDate,
    this.reminderTime,
    required this.description,
    this.userId,
  });
}
