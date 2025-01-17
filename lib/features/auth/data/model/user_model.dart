import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  @JsonKey(name: 'first_name')
  final String firstName;

  @JsonKey(name: 'last_name')
  final String lastName;

  @JsonKey(name: 'type_user')
  final String typeUser;

 /* @JsonKey(name: 'car_num')
  final String carNum;*/

  @JsonKey(name: 'phone_num')
  final String phoneNum;


  final int id;

  final String ? balance;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.typeUser,
   // required this.carNum,
    required this.phoneNum,
    required this.id,
    required this.balance,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
