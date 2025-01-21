class ApiConfig {

  static const String baseUrl = 'http://192.168.186.163:8000/api/';

  static const String login = '${baseUrl}login';
  static const String signup = '${baseUrl}signup';


  static const String logout = '${baseUrl}logout';
  static const String reservations = '${baseUrl}reservations';
  static const String getAvailableParking = '${baseUrl}available_parking';

  static const String handCheck = '${baseUrl}handCheck';
  static const String paid = '${baseUrl}deposit';
  static const String calculate = '${baseUrl}reservations/calculate';
  static const String updateParkingSpot = '${baseUrl}reservations/update-expired';
  static const String deleteParkingSpot = '${baseUrl}parking-spots-delete';
  static const String addParkingSpot = '${baseUrl}parking-spots';

  //certificate
  static const String sendCertificate='${baseUrl}generate-csr';
  static const String downloadCertificate='${baseUrl}download-certificate-file';
  static const String test='${baseUrl}test';

}
