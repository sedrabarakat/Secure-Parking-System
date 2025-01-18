// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calc_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CalcModel _$CalcModelFromJson(Map<String, dynamic> json) => CalcModel(
      json['spot_number'] as String,
      json['current_time'] as String,
      json['start_time'] as String,
      (json['amount'] as num).toDouble(),
    );

Map<String, dynamic> _$CalcModelToJson(CalcModel instance) => <String, dynamic>{
      'spot_number': instance.spotNumber,
      'current_time': instance.currentTime,
      'start_time': instance.startTime,
      'amount': instance.amount,
    };
