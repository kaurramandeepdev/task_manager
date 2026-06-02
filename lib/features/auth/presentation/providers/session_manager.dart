import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/models/session_model.dart';

class SessionManager {
  static const _userKey = 'user';

  Future<void> saveUser(
      SessionUser user,
      ) async {
    final prefs =
    await SharedPreferences.getInstance();

    debugPrint("id = ${user.id}");
    debugPrint("name = ${user.name}");
    debugPrint("email = ${user.email}");
    debugPrint("token = ${user.token}");
    await prefs.setString(
      _userKey,
      jsonEncode({
        'id': user.id,
        'name': user.name,
        'email': user.email,
        'token': user.token,
      }),
    );

  }

  Future<SessionUser?> getUser() async {
    final prefs =
    await SharedPreferences.getInstance();

    final data =
    prefs.getString(_userKey);

    if (data == null) {
      return null;
    }

    final json =
    jsonDecode(data);

    return SessionUser(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      token: json['token'],
    );
  }

  Future<void> clearSession() async {
    final prefs =
    await SharedPreferences.getInstance();

    await prefs.remove(_userKey);
  }
}