// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'keyPairModel.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RSAKeysPairModelAdapter extends TypeAdapter<RSAKeysPairModel> {
  @override
  final int typeId = 1;

  @override
  RSAKeysPairModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RSAKeysPairModel(
      publicKey: fields[0] as String,
      privateKey: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, RSAKeysPairModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.publicKey)
      ..writeByte(1)
      ..write(obj.privateKey);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RSAKeysPairModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
