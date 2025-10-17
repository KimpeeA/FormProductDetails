import 'package:flutter/material.dart';

class UserData {
  final String name;
  final String email;
  final String gender;

  UserData({
    required this.name,
    required this.email,
    required this.gender,
  });

  Map<String, dynamic> toMap() => {
    'Name': name,
    'Email': email,
    'Gender': gender,
  };

  factory UserData.fromControllers(TextEditingController nameCtrl,
      TextEditingController emailCtrl, String gender) {
    return UserData(
      name: nameCtrl.text,
      email: emailCtrl.text,
      gender: gender,
    );
  }
}
