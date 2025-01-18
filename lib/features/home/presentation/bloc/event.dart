import 'package:equatable/equatable.dart';

abstract class HomeEvents extends Equatable{}

class ReserveParkEvent extends HomeEvents{

  final String time;
  final String parkNum;


  ReserveParkEvent(this.time, this.parkNum);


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
 final String amount;
  PaidEvent(this.amount);

  @override
  List<Object?> get props => [amount];

}

class CalcPaidEvent extends  HomeEvents{
 final String spotNum;
  CalcPaidEvent(this.spotNum);

  @override
  List<Object?> get props => [spotNum];

}

class UpdateReservationEvent extends  HomeEvents{

  @override
  List<Object?> get props => [];

}

