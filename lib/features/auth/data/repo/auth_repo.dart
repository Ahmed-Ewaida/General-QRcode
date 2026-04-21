// ignore_for_file: strict_top_level_inference

import 'package:final_project/features/auth/data/model/login_model.dart';
import 'package:final_project/features/auth/data/model/sign_up_model.dart';

abstract class AuthRepo {
  Future<bool> login({required LoginModel model});
  Future<bool> signUp({required SignUpModel model});
}
