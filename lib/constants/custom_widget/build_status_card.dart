import 'package:flutter/material.dart';

import '../../main.dart';

Widget buildStatusCard(
  String title,
  String count,
  String subtitle,
  Color bgColor,
  Color borderColor,
) {
  return Container(
    padding: EdgeInsets.all(width * 0.04),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(width * 0.03),
    ),
    child: Row(
      children: [
        Container(
          width: width * 0.011,
          height: width * 0.15,
          decoration: BoxDecoration(
            color: borderColor,
            borderRadius: BorderRadius.circular(width * 0.03),
          ),
        ),
        SizedBox(width: width * 0.02),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: width * 0.04,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: width * 0.02),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  count,
                  style: TextStyle(
                    fontSize: width * 0.055,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: width * 0.01),
                Padding(
                  padding: EdgeInsets.only(bottom: width * 0.008),
                  child: Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: width * 0.035,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}
