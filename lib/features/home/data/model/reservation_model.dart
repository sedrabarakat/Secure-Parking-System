
import 'package:json_annotation/json_annotation.dart';
part 'reservation_model.g.dart';

@JsonSerializable()
class ReservationModel {
  @JsonKey(name: "user_id")
  int userId;
  @JsonKey(name: "parking_spot_id")
  int parkingSpotId;
  @JsonKey(name: "reservation_time")
  String reservationTime;
  int id;

  ReservationModel(
      this.userId, this.parkingSpotId, this.reservationTime, this.id);

  factory ReservationModel.fromJson(Map<String, dynamic> json) =>
      _$ReservationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReservationModelToJson(this);
}


