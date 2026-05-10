import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProfileService extends ChangeNotifier {
  void updateProfile(
    UserModel user, {
    required String name,
    required String course,
    required String year,
    required String phone,
  }) {
    user.name = name;
    user.course = course;
    user.year = year;
    user.phone = phone;
    notifyListeners();
  }
}
