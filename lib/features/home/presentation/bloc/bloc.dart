import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:information_security/features/home/data/model/park_model.dart';
import 'package:information_security/features/home/domain/usecase/usecase.dart';
import 'package:information_security/features/home/presentation/bloc/event.dart';
import 'package:information_security/features/home/presentation/bloc/states.dart';

class HomeBloc extends Bloc<HomeEvents,HomeStates>{

  HomeUseCase homeUseCase;

  HomeBloc(this.homeUseCase):super(InitHomeState()){
    on<GetAvailableParkEvent>(getAvailablePark);
    on<ReserveParkEvent>(reservePark);
    on<HandCheckEvent>(handCheck);

    add(HandCheckEvent());
  }

  static HomeBloc get(context)=>BlocProvider.of(context);


  List<ParkModel>parkList=[];
  Future<void>getAvailablePark(GetAvailableParkEvent event, Emitter<HomeStates>emit)
  async{
    emit(LoadingGetAvailableParkState());
    await homeUseCase.getAvailableParking().then(
        (result){
          result.fold((error){
            emit(ErrorGetAvailableParkState(error));
          }, (list){
            parkList=list;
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
          }, (success){
            emit(SuccessReserveParkState());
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
}