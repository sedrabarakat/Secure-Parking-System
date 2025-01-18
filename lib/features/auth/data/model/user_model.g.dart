// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      typeUser: json['type_user'] as String,
      phoneNum: json['phone_num'] as String,
      id: (json['id'] as num).toInt(),
      balance: json['balance'] as String?,
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'type_user': instance.typeUser,
      'phone_num': instance.phoneNum,
      'id': instance.id,
      'balance': instance.balance,
    };
