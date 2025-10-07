import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc_complete_series/models/user/user_model.dart';
import 'package:flutter_bloc_complete_series/services/storage/local_storage.dart';

class SessionControl {
  UserModel user = UserModel();
  bool? isLogin;

  // Step 1: Private Constructor
  SessionControl._internal() {
    isLogin = false;
  }

  // Step 2: Singleton Instance
  static final SessionControl _session = SessionControl._internal();

  // Step 3: Factory constructor to return the same instance
  factory SessionControl() {
    return _session;
  }

  final LocalStorage localStorage = LocalStorage();

  // Save user details after login
  Future<void> saveUserInPreference(dynamic user) async {
    localStorage.setValue('token', jsonEncode(user));

    // storing value to check login
    localStorage.setValue('isLogin', 'true');
  }

  // Get user details from localstorage
  Future<void> getUserFromPreference() async {
    try {
      var userData = await localStorage.storage.read(key: 'token');
      var isLogin = await localStorage.storage.read(key: 'isLogin');

      if (userData!.isNotEmpty) {
        print("userData $userData");
        SessionControl().user = UserModel.fromJson(jsonDecode(userData));
      }

      // if we not found user details we set user is not login
      SessionControl().isLogin = isLogin == 'true' ? true : false;
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
