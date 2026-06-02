import 'dart:convert';

import 'package:information_security/core/data/data_sources/local.dart';
import 'package:information_security/core/data/models/base_model.dart';
import 'package:information_security/core/domain/api/api_config.dart';
import 'package:information_security/core/domain/network/services/api_service.dart';
import 'package:information_security/features/home/data/model/park_model.dart';

abstract class HomeRemoteDataSource{
  Future<List<ParkModel>>getAvailableParking();
  Future<BaseModel> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime,
    required String signature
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

  Future<BaseModel> deleteParkingSpot({
    required String spotNum
  });

  Future<BaseModel> addParkingSpot({required String spotNum});

  Future<BaseModel> sendCertificate({required String common_name});
  
  Future<BaseModel> downloadCertificate();
  
  Future<BaseModel> test(String certificate);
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
    required String encryptedTime,
    required String signature
}) async {
    final response = await apiServices.post(ApiConfig.reservations,
    body: {
      "encryptedTexts":
      [
        encryptedParkNum,
        encryptedTime
      ],
      "signature": signature,
      "crt":HiveService.certificateBox!.get("certificate")
    });
    return BaseModel(data: response['reservation'],msg: response['message']);
  }
//////////////////////////////////////////////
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
      "encryptedText":encryptedText,
      "crt":HiveService.certificateBox!.get("certificate")
    });
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> addParkingSpot({
    required String spotNum
})
  async{
    final response=await apiServices.post(
        ApiConfig.addParkingSpot,
      body: {
      "spot_number":spotNum,
      "status": "available"
      }
        );
    return BaseModel(data: response['parking_spot'],msg: response['message']);
  }

  @override
  Future<BaseModel> deleteParkingSpot({
    required String spotNum
  }) async{
    final response=await apiServices.delete(
        ApiConfig.deleteParkingSpot,
        body: {
          "spot_number":spotNum,
        }
    );
    return BaseModel(data: null,msg: response['message']);
  }

//////////////////////////////////
  @override
  Future<BaseModel> downloadCertificate() async {
    final response = await apiServices.getCrt(ApiConfig.downloadCertificate);
     return BaseModel(data:response);
  }
//////////////////////////////

  @override
  Future<BaseModel> sendCertificate({required String common_name}) async {
    final response=await apiServices.post(ApiConfig.sendCertificate,body:
    {
      "email":"joudi@gmail.com",
      "common_name":common_name
    }
    );
    return BaseModel(msg: response['message'],data: response['certificate_download_url']);
  }

  @override
  Future<BaseModel> test(String certificate) async {
    final response=await apiServices.post(ApiConfig.test,body:
    {
      "crt":certificate
    }
    );
    return BaseModel(msg: response['message'],data: null);
  }




}