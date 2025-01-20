import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

abstract class ApiServices {
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
  });

  Future<dynamic> getCrt(
      String path, {
        Map<String, dynamic>? queryParams,
        Map<String, dynamic>? body,
      });

  Future post(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
    FormData? formData,
  });

  Future put(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
    FormData? formData,
  });
  Future<dynamic> delete(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
  });
  Future<dynamic> patch(
      String path, {
        Map<String, dynamic>? queryParams,
        Map<String, dynamic>? body,
        FormData? formData,
      });
}
