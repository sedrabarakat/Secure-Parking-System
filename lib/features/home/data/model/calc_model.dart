
import 'package:json_annotation/json_annotation.dart';
part 'calc_model.g.dart';
@JsonSerializable()
class CalcModel{
  @JsonKey(name: "spot_number")
  String spotNumber;
  @JsonKey(name:"current_time")
  String currentTime;
  @JsonKey(name:"start_time")
  String startTime;
  @JsonKey(name:"amount")
  double amount;


  CalcModel(this.spotNumber, this.currentTime, this.startTime, this.amount);

  factory CalcModel.fromJson(Map<String, dynamic> json) =>
      _$CalcModelFromJson(json);

  Map<String, dynamic> toJson() => _$CalcModelToJson(this);
}