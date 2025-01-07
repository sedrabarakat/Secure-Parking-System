import 'package:dio/dio.dart';


import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../data/data_sources/local.dart';
import '../../api/api_config.dart';

class DioHelper {
  static final DioHelper _instance = DioHelper._internal();

  static late Dio _dio;
  static String? _token;

  DioHelper._internal() {
    init();
  }

  static Future<void> init() async {
    _dio = Dio();
    if (HiveService.Auth_Box!.get('token')!=null) {
      _token = HiveService.Auth_Box!.get('token');
    }
    _initApiClient();
  }

  factory DioHelper() {
    return _instance;
  }

  static void _initApiClient() {
    if (_token != null) {
      _dio.options.headers["Authorization"] = "Bearer $_token";
    }
    _dio.options.headers['Accept'] = 'application/json';
    _dio.options.headers['Content-Type'] = 'application/json';
    _dio.options.baseUrl = ApiConfig.baseUrl;
    _dio.options.responseType = ResponseType.plain;
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90));
    _dio.interceptors.add(
        InterceptorsWrapper(onError: (error, handler) async {
      try {
        if (error.response?.statusCode == 401 &&
            !error.requestOptions.path.contains('refresh') &&
            HiveService.Auth_Box!.get('token')!=null) {
          // final responseBody = await post(ApiConfig.refreshToken,
          //     body: {'refreshToken': CacheHelper.getString('refresh-token')});
          setTokenHeader();
          // final Map<String, dynamic> jsonBody = jsonDecode(responseBody);
          // await setToken(jsonBody['accessToken']);
          final response = await _dio.request(
            error.requestOptions.path,
            cancelToken: error.requestOptions.cancelToken,
            data: error.requestOptions.data,
            onReceiveProgress: error.requestOptions.onReceiveProgress,
            onSendProgress: error.requestOptions.onSendProgress,
            queryParameters: error.requestOptions.queryParameters,
          );
          handler.resolve(response);
        } else {
          return handler.next(error);
        }
      } catch (e) {
        removeToken();
        return handler.next(error);
      }
    }));
  }

  static bool get isLoggedIn {
    return _token != null;
  }

  static Future<void> setToken(String token) async {
    HiveService.Auth_Box!.put('token', token);
    _token = token;
    _dio.options.headers["Authorization"] = "Bearer $_token";
    print('Access token set');
  }

  static Future<void> setTokenHeader() async {
    _dio.options.headers["Authorization"] = "Bearer $_token";
    print('Access token set');
  }

  static void removeToken() {
    HiveService.Auth_Box!.delete('token');
    _token = null;
    _dio.options.headers["Authorization"] = null;
    print('Access token removed');
  }

  Dio get dio => _dio;
}
