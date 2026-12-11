import 'package:hive_flutter/hive_flutter.dart';
import 'package:gift_list_app/Model/gift_model.dart';

class GiftService {
  final Box<GiftModel> giftBox = Hive.box<GiftModel>('giftBox');

  Future<int> addGift(GiftModel gift) async {
  final id = await giftBox.add(gift);

  return id;
}

  List<GiftModel> getAllGifts() {
    return giftBox.values.toList();
  }

  int getGiftKey(int index) {
    return giftBox.keyAt(index) as int;
  }

  Future<void> updateGift(int index, GiftModel gift) async {
    await giftBox.putAt(index, gift);
  }

  Future<void> deleteGift(int index) async {
    await giftBox.deleteAt(index);
  }
}