// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';
import 'package:final_project/core/cache/cache_helper.dart';
import 'package:final_project/features/auth/data/model/login_model.dart';
import 'package:final_project/features/auth/data/model/sign_up_model.dart';
import 'package:final_project/features/auth/data/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  @override
  Future<bool> login({required LoginModel model}) async {
    await CacheHelper.init();
    List<String> accounts = CacheHelper.getStringList(key: "accounts") ?? [];
    for (final userJson in accounts) {
      try {
        // userJson sample: "{username: Ahmed, email: test@gmail.com, password: 123456, confirmPassword: 123456}"
        final userMap = <String, String>{};
        final entries = userJson.substring(1, userJson.length - 1).split(', ');
        for (final entry in entries) {
          final kv = entry.split(': ');
          if (kv.length == 2) {
            userMap[kv[0]] = kv[1];
          }
        }
        if (userMap["email"] == model.email &&
            userMap["password"] == model.password) {
          log("success login");
          return true; // Login success
        }
      } catch (_) {
        continue;
      }
    }
    log("failer login");
    return false; // Login failed
  }

  @override
  Future<bool> signUp({required SignUpModel model}) async {
    await CacheHelper.init();
    // Retrieve current accounts
    List<String> accounts = CacheHelper.getStringList(key: "accounts") ?? [];
    await CacheHelper.set(key: "username", value: model.username);
    print(accounts);
    for (final userJson in accounts) {
      try {
        // Parse the userJson string to Map
        final userMap = <String, String>{};
        final entries = userJson.substring(1, userJson.length - 1).split(', ');
        for (final entry in entries) {
          final kv = entry.split(': ');
          if (kv.length == 2) {
            userMap[kv[0]] = kv[1];
          }
        }
        if (userMap["email"] == model.email) {
          return false;
        }
      } catch (_) {
        // ignore malformed user data and continue
        continue;
      }
    }

    // Serialize new user data to a JSON string
    final newUserMap = {
      "username": model.username,
      "email": model.email,
      "password": model.password,
      "confirmPassword": model.confirmPassword,
    };
    final newUserJson = newUserMap.toString();

    // Add new user
    accounts.add(newUserJson);

    // Store updated accounts list in SharedPreferences
    await CacheHelper.set(key: "accounts", value: accounts);
    return true;
  }
} // Check if email already exists

