import 'package:equatable/equatable.dart';
import 'package:information_security/features/home/data/model/park_model.dart';

abstract class HomeEvents extends Equatable{}

class ReserveParkEvent extends HomeEvents{

  final int id;
  final String time;
  final String parkNum;


  ReserveParkEvent(this.id,this.time, this.parkNum);


  @override
  List<Object?> get props => [time,parkNum];
}

class GetAvailableParkEvent extends HomeEvents{

  @override
  List<Object?> get props => [];

}

class HandCheckEvent extends  HomeEvents{

  @override
  List<Object?> get props => [];

}

class PaidEvent extends   HomeEvents{
  ParkModel parkModel;
 final String amount;
  PaidEvent(this.parkModel,this.amount);

  @override
  List<Object?> get props => [parkModel,amount];

}

class CalcPaidEvent extends  HomeEvents{
 final ParkModel parkModel;
  CalcPaidEvent(this.parkModel);

  @override
  List<Object?> get props => [parkModel];

}

class UpdateReservationEvent extends  HomeEvents{

  @override
  List<Object?> get props => [];

}

class AddParkingSpotEvent extends  HomeEvents{
  final String spotNum;
  AddParkingSpotEvent(this.spotNum);

  @override
  List<Object?> get props => [spotNum];

}

class DeleteParkingSpotEvent extends  HomeEvents{
  final String spotNum;
  DeleteParkingSpotEvent(this.spotNum);

  @override
  List<Object?> get props => [spotNum];

}

class SendCertificateEvent extends HomeEvents{
  final String name;
  SendCertificateEvent(this.name);

  @override
  List<Object?> get props => [];
}


class DownloadCertificateEvent extends HomeEvents{
  @override
  List<Object?> get props => [];
}