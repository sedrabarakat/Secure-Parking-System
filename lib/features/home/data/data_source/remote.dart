import 'package:information_security/core/data/models/base_model.dart';
import 'package:information_security/core/domain/api/api_config.dart';
import 'package:information_security/core/domain/network/services/api_service.dart';
import 'package:information_security/features/home/data/model/park_model.dart';

abstract class HomeRemoteDataSource{
  Future<List<ParkModel>>getAvailableParking();
  Future<BaseModel> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime
  });

  Future<String> keysHandCheck({
    required String publicKey,
  });

  Future<BaseModel> paidReservation({
    required String encryptedKey,
    required String encryptedIv,
    required String encryptedText
  });
  Future<Map<String,dynamic>> calculatePaid({
    required spotNumber
});

  Future<BaseModel> updateReservation();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource{
  
  ApiServices apiServices;

  HomeRemoteDataSourceImpl(this.apiServices);

  @override
  Future<List<ParkModel>> getAvailableParking() async {
    final response = await apiServices.get(ApiConfig.getAvailableParking);
    List<ParkModel> parkList = ParkModel.getParkingList(response['Available']);
    return parkList;
  }

  @override
  Future<BaseModel> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime
}) async {
    final response = await apiServices.post(ApiConfig.reservations,
    body: {
      "encryptedTexts":
      [
        encryptedParkNum,
        encryptedTime
      ]
    });
    return BaseModel(data: response['reservation'],msg: response['message']);
  }

  @override
  Future<String> keysHandCheck({required String publicKey})async{
    final response = await apiServices.post(ApiConfig.handCheck,
        body: {
          "public_key":publicKey
        });

    return response['public_key'];
  }



  @override
  Future<Map<String,dynamic>> calculatePaid({required spotNumber})async{
    final response=await apiServices.post(ApiConfig.calculate,
    body: {
      "spot_number":spotNumber
    });
    return response;
  }

  @override
  Future<BaseModel> updateReservation()async{
    final response=await apiServices.post(ApiConfig.updateParkingSpot,);
    return BaseModel(msg: response['message'],data: null);
  }

  @override
  Future<BaseModel> paidReservation({required String encryptedKey, required String encryptedIv, required String encryptedText})
  async{
    final response=await apiServices.post(ApiConfig.paid,
    body: {
      "key":encryptedKey,
      "iv":encryptedIv,
      "encryptedText":encryptedText
    });
    return BaseModel(data: response['data']);
  }



}