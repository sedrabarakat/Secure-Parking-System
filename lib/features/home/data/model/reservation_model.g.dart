// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReservationModel _$ReservationModelFromJson(Map<String, dynamic> json) =>
    ReservationModel(
      (json['user_id'] as num).toInt(),
      (json['parking_spot_id'] as num).toInt(),
      json['reservation_time'] as String,
      (json['id'] as num).toInt(),
    );

Map<String, dynamic> _$ReservationModelToJson(ReservationModel instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'parking_spot_id': instance.parkingSpotId,
      'reservation_time': instance.reservationTime,
      'id': instance.id,
    };
