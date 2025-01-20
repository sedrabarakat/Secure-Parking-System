// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'park_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParkModel _$ParkModelFromJson(Map<String, dynamic> json) => ParkModel(
      (json['id'] as num).toInt(),
      json['spot_number'] as String,
      json['status'] as String,
      json['reserveByMe'] as bool?,
    );

Map<String, dynamic> _$ParkModelToJson(ParkModel instance) => <String, dynamic>{
      'id': instance.id,
      'spot_number': instance.spotNumber,
      'status': instance.status,
      'reserveByMe': instance.reserveByMe,
    };
