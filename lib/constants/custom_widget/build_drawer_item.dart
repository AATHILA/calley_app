import 'package:flutter/material.dart';

import '../../main.dart';

Widget buildDrawerItem({
  required AssetImage icon,
  required String title,
  required VoidCallback onTap,
}) {
  return ListTile(
    leading: Container(
      width: width * 0.11,
      height: width * 0.086,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(width * 0.04),
      ),

      child: Center(
        child: Image(
          image: icon,
          width: width * 0.05,
          height: width * 0.05,
          color: Colors.black,
          fit: BoxFit.cover,
        ),
      ),
    ),
    title: Text(
      title,
      style: TextStyle(fontSize: width * 0.03, fontWeight: FontWeight.w500),
    ),
    onTap: onTap,
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
  );
}
