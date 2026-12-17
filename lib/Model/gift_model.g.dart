// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GiftModelAdapter extends TypeAdapter<GiftModel> {
  @override
  final int typeId = 2;

  @override
  GiftModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GiftModel(
      image: fields[0] as String,
      name: fields[1] as String,
      person: fields[2] as String,
      price: fields[3] as String,
      status: fields[4] as String,
      giftDate: fields[5] as DateTime?,
      reminderTime: fields[6] as String?,
      description: fields[7] as String,
      userId: fields[8] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, GiftModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.image)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.person)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.status)
      ..writeByte(5)
      ..write(obj.giftDate)
      ..writeByte(6)
      ..write(obj.reminderTime)
      ..writeByte(7)
      ..write(obj.description)
      ..writeByte(8)
      ..write(obj.userId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GiftModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
