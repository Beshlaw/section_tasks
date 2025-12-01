import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:learning/models/user_data_model.dart';
import 'package:learning/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com/auth'));
  UserService() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final SharedPreferences prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('AccessToken');
          if (token != null && token.isNotEmpty) {
            options.headers = {'Authorization': 'Bearer $token'};
          }
          return handler.next(options);
        },
      ),
    );
  }

  Future<UserDataModel> loginUser(String username, String password) async {
    UserDataModel user = UserDataModel();
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final response = await dio.post(
        '/login',
        data: {"username": username, "password": password, "expiresInMins": 1},
      );

      user = UserDataModel.fromJson(response.data);
      prefs.setString('AccessToken', user.accessToken ?? '');
      prefs.setString('RefreshToken', user.refreshToken ?? '');
    } catch (e) {
      debugPrint('error ${e.toString()}');
    }
    return user;
  }

  Future<UserModel> getUserData() async {
    UserModel user = UserModel();

    try {
      final response = await dio.get('/me');
      log('${response.data}');
      user = UserModel.fromJson(response.data);
      return user;
    } on DioException catch (e) {
      if (e.response!.statusCode == 401) {
        await refreshToken();
        final response = await dio.get('/me');
        user = UserModel.fromJson(response.data);
      } else {
        log('Error from user api: ${e.toString()}');
      }
      return user;
    }
  }

  refreshToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      final response = await dio.post(
        '/refresh',
        data: {
          'refreshToken': prefs.getString('RefreshToken'),
          'expiresInMins': 1,
        },
      );
      prefs.setString('AccessToken', response.data["accessToken"] ?? '');
      prefs.setString('RefreshToken', response.data['refreshToken'] ?? '');
    } catch (e) {
      log(e.toString());
    }
    log('done');
  }
}
