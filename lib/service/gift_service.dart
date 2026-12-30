import 'dart:async';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:gift_list_app/Model/gift_model.dart';

class GiftService {
  late final Box<GiftModel> giftBox = 
  Hive.box<GiftModel>('giftBox');


Future<int> addGift(GiftModel gift, int userId)async{
if(gift.userId != userId){
throw Exception('Invalid user Id');
 }
 return await giftBox.add(gift);
}

Future<List<GiftModel>> getGiftsByUser(int userId)async{
return await Future.value(
  giftBox.values
  .where((gift) => gift.userId == userId)
  .toList (),
);
}

Future<int?> getGiftKey(GiftModel gift)async{
for(var key in giftBox.keys){
  if(identical(giftBox.get(key),gift)){
    return key as int;
  }
}
return null;
}

Future<void> updateGift(
GiftModel oldGift,
GiftModel updatedGift,
int userId,
) async{
  if(oldGift.userId != userId ||
     updatedGift.userId != userId) {
      return;
     }
     final key = await getGiftKey(oldGift);
    if (key != null){
      await giftBox.put(key, updatedGift);
    }
}

Future<void> deleteGift(
  GiftModel gift,
  int userId,
)async{
  if(gift.userId != userId){
    return;
  }
final key = await getGiftKey(gift);
if(key != null){
  await giftBox.delete(key);
}
}

}
