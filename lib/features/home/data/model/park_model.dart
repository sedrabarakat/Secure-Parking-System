import 'package:json_annotation/json_annotation.dart';

part 'park_model.g.dart';

@JsonSerializable()
class ParkModel {
  int id;
  @JsonKey(name: 'spot_number')
  String spotNumber;
  String status;
  bool ? reserveByMe;

  ParkModel(this.id, this.spotNumber, this.status,this.reserveByMe);

  factory ParkModel.fromJson(Map<String, dynamic> json) =>
      _$ParkModelFromJson(json);

  Map<String, dynamic> toJson() => _$ParkModelToJson(this);

  static List<ParkModel> getParkingList (List<dynamic>json){
    List<ParkModel>parkList=[];
    for(int i=0;i<json.length;i++){
      parkList.add(ParkModel.fromJson(json[i]));
    }
    return parkList;
  }
}
