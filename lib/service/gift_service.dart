import 'package:hive_flutter/hive_flutter.dart';
import 'package:gift_list_app/Model/gift_model.dart';

class GiftService {

  final Box<GiftModel> giftBox = Hive.box<GiftModel>('giftBox');

  // CREATE - Add Gift
  Future<void> addGift(GiftModel gift) async {
    await giftBox.add(gift);
  }

  // READ - Get All Gifts
  List<GiftModel> getAllGifts() {
    return giftBox.values.toList();
  }

  // UPDATE - Edit Gift
  Future<void> updateGift(int index, GiftModel gift) async {
    await giftBox.putAt(index, gift);
  }

  // DELETE - Remove Gift
  Future<void> deleteGift(int index) async {
    await giftBox.deleteAt(index);
  }
}