import 'package:flutter/material.dart';

import '../../main.dart';

Widget buildTextField({
  required String hint,
  required IconData icon,
  required TextEditingController controller,
  bool isPassword = false,
  TextInputType? keyboardType,
}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      height: width * 0.12,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(width * 0.03),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 15),
          suffixIcon: Icon(icon, color: Colors.grey.shade600, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    ),
  );
}
