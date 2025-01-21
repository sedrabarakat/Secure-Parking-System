// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:dio/dio.dart';
import '../../error_handler/network_exceptions.dart';
import 'api_service.dart';

class ApiServicesImp implements ApiServices {
  final Dio _dio;

  ApiServicesImp(this._dio);

  @override
  Future delete(String path,
      {Map<String, dynamic>? queryParams, Map<String, dynamic>? body}) async {
    try {
      final response =
      await _dio.delete(path, queryParameters: queryParams, data: body);
      if (response.statusCode != 200) {
        throw NetworkExceptions.handleResponse(response);
      }
      return _handleResponseAsJson(response);
    } catch (e) {
      print('DELETE error Connection Exception => $e');
      throw NetworkExceptions.getException(e);
    }
  }

  @override
  Future get(String path,
      {Map<String, dynamic>? queryParams, Map<String, dynamic>? body}) async {
    try {
      final response =
      await _dio.get(path, queryParameters: queryParams, data: body);

      if (response.statusCode != 200) {
        if (response.statusCode == 201) {
          return _handleResponseAsJson(response);
        } else {
          throw NetworkExceptions.handleResponse(response);
        }
      }

      return _handleResponseAsJson(response);
    } catch (e) {
      print('GET error Connection Exception => $e');
      throw NetworkExceptions.getException(e);
    }
  }

  @override
  Future patch(String path,
      {Map<String, dynamic>? queryParams,
        Map<String, dynamic>? body,
        FormData? formData}) async {
    try {
      final response =
      await _dio.patch(path, queryParameters: queryParams, data: body);
      if (response.statusCode != 200) {
        throw NetworkExceptions.handleResponse(response);
      }
      return _handleResponseAsJson(response);
    } catch (e) {
      print('PATCH error Connection Exception => $e');
      throw NetworkExceptions.getException(e);
    }
  }

  @override
  Future post(String path,
      {Map<String, dynamic>? queryParams,
        Map<String, dynamic>? body,
        FormData? formData,
        int doneStatusCode = 201}) async {
    try {
      final response = await _dio.post(
        path,
        queryParameters: queryParams,
        data: body ?? formData,
      );
      print(response.statusCode);
      if (response.statusCode != doneStatusCode && response.statusCode != 200) {
        throw NetworkExceptions.handleResponse(response);
      }
      return _handleResponseAsJson(response);
    } catch (e) {
      //print(e.response?.data);
      print('POST error Connection Exception => $e');
      throw NetworkExceptions.getException(e);
    }
  }

  @override
  Future put(String path,
      {Map<String, dynamic>? queryParams,
        Map<String, dynamic>? body,
        FormData? formData}) async {
    try {
      final response =
      await _dio.put(path, queryParameters: queryParams, data: body);
      if (response.statusCode != 200) {
        throw NetworkExceptions.handleResponse(response);
      }
      return _handleResponseAsJson(response);
    } catch (e) {
      print('PUT error Connection Exception => $e');
      throw NetworkExceptions.getException(e);
    }
  }


  dynamic _handleResponseAsJson(Response response) {
    final responseAsJson = response.data.toString().isEmpty
        ? {}
        : jsonDecode(response.data.toString());
    return responseAsJson;
  }

  @override
  Future getCrt(String path, {Map<String, dynamic>? queryParams, Map<String, dynamic>? body}) async {
    try {
      final response =
          await _dio.get(path, queryParameters: queryParams, data: body);

      if (response.statusCode != 200) {
        if (response.statusCode == 201) {
          return _handleResponseAsJson(response);
        } else {
          throw NetworkExceptions.handleResponse(response);
        }
      }
      if (response.headers.value('content-type')?.contains('text/plain') == true) {
        return response.data;
      }
      return _handleResponseAsJson(response);
    } catch (e) {
      print('GET error Connection Exception => $e');
      throw NetworkExceptions.getException(e);
    }
  }
}

