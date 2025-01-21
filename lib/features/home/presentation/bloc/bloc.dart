import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:information_security/features/home/data/data_source/remote.dart';
import 'package:information_security/features/home/data/model/calc_model.dart';
import 'package:information_security/features/home/data/model/park_model.dart';
import 'package:information_security/features/home/domain/usecase/usecase.dart';
import 'package:information_security/features/home/presentation/bloc/event.dart';
import 'package:information_security/features/home/presentation/bloc/states.dart';
import '../../../../core/data/data_sources/local.dart';
import '../../../../core/data/models/base_model.dart';
import '../../../../core/domain/network/services/api_services_impl.dart';
import '../../../../core/helpers/encrypte_helper/rsa_encryptor.dart';

class HomeBloc extends Bloc<HomeEvents,HomeStates>{

  HomeUseCase homeUseCase;

  HomeBloc(this.homeUseCase):super(InitHomeState()){
    on<GetAvailableParkEvent>(getAvailablePark);
    on<ReserveParkEvent>(reservePark);
    on<HandCheckEvent>(handCheck);
    on<CalcPaidEvent>(calcPaid);
    on<UpdateReservationEvent>(updateParking);
    on<PaidEvent>(reservationPaid);
    on<AddParkingSpotEvent>(addParkingSpot);
    on<DeleteParkingSpotEvent>(deleteParkingSpot);
    on<SendCertificateEvent>(sendCertificate);
    on<DownloadCertificateEvent>(downloadCertificate);


    add(HandCheckEvent());

  }

  static HomeBloc get(context)=>BlocProvider.of(context);


  List<ParkModel>parkList=[];
  List<ParkModel>parkByMeList=[];

  Future<void>getAvailablePark(GetAvailableParkEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingGetAvailableParkState());
    await homeUseCase.getAvailableParking().then(
        (result){
          result.fold((error){
            emit(ErrorGetAvailableParkState(error));
          }, (list){
            parkList=list;
            parkList=list+parkByMeList;
            emit(SuccessGetAvailableParkState());
          });
        }
    );
  }


  Future<void>reservePark(ReserveParkEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingReserveParkState());
    await homeUseCase.parkReservation(
        encryptedParkNum: event.parkNum,
        encryptedTime: event.time).then(
            (result){
          result.fold((error){
            emit(ErrorReserveParkState(error));
            print(error);
          }, (model){
            parkByMeList.add(ParkModel(event.id, event.parkNum,"Not Available",true));
            add(GetAvailableParkEvent());
            emit(SuccessReserveParkState(event.parkNum));
          });
        }
    );
  }

  Future<void>handCheck(HandCheckEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingHandCheckState());
    await homeUseCase.keysHandCheck().then(
            (result){
          result.fold((error){
            emit(ErrorHandCheckState(error));
          }, (success){
            emit(SuccessHandCheckState());
          });
        }
    );
  }

  CalcModel ? calcModel;
  Future<void>calcPaid(CalcPaidEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingCalcPaidState());
    await homeUseCase.calculatePaid(spotNumber: event.parkModel.spotNumber).then(
            (result){
          result.fold((error){
            emit(ErrorCalcPaidState(error));
          }, (calculate){
            calcModel=calcModel;
            add(PaidEvent(event.parkModel,calculate.amount.toString()));
            emit(SuccessCalcPaidState());
          });
        }
    );
  }

  Future<void>updateParking(UpdateReservationEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingUpdateParkingState());
    await homeUseCase.updateReservation().then(
            (result){
          result.fold((error){
            emit(ErrorUpdateParkingState(error));
          }, (message){
            add(GetAvailableParkEvent());
            emit(SuccessUpdateParkingState());
          });
        }
    );
  }

  Future<void>reservationPaid(PaidEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingPaidState());
    await homeUseCase.paidReservation(amount: event.amount).then(
            (result){
          result.fold((error){
            emit(ErrorPaidState(error));
          }, (message){
            parkByMeList.remove(event.parkModel);
            add(UpdateReservationEvent());
            emit(SuccessPaidState());
          });
        }
    );
  }

  Future<void>addParkingSpot(AddParkingSpotEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingAddParkingState());
    await homeUseCase.addParkingSpot(spotNum: event.spotNum).then(
            (result){
          result.fold((error){
            emit(ErrorAddParkingState(error));
          }, (message){
            add(GetAvailableParkEvent());
            emit(SuccessAddParkingState(message));
          });
        }
    );
  }

  Future<void>deleteParkingSpot(DeleteParkingSpotEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingDeleteParkingState());
    await homeUseCase.deleteParkingSpot(spotNum: event.spotNum).then(
            (result){
          result.fold((error){
            emit(ErrorDeleteParkingState(error));
          }, (message){
            add(GetAvailableParkEvent());
            emit(SuccessDeleteParkingState(message));
          });
        }
    );
  }


  Future<void>sendCertificate(SendCertificateEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingCertificateState());
    await homeUseCase.sendCertificate(name: event.name).then(
            (result){
          result.fold((error){
            emit(ErrorCertificateState(error));
          }, (message){
            add(DownloadCertificateEvent());
            emit(SuccessCertificateState(message));
          });
        }
    );
  }

  Future<void>downloadCertificate(DownloadCertificateEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingDownloadCertificateState());
    await homeUseCase.downloadCertificate().then(
            (result){
          result.fold((error){
            emit(ErrorDownloadCertificateState(error));
          }, (certificate){
            emit(SuccessDownloadCertificateState(certificate));

          });
        }
    );

  }
}



