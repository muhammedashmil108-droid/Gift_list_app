class GiftModel {
  final String image;
  final String name;
  final String person;
  final String price;
  final String status;
  final DateTime? giftDate;
  final String? reminderTime;
  final String description;

  GiftModel({
    required this.image,
    required this.name,
    required this.person,
    required this.price,
    required this.status,
    this.giftDate,
    this.reminderTime,
    required this.description,
  });
}