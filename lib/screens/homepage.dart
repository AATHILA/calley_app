import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/custom_widget/build_bottom_navigation.dart';
import '../constants/custom_widget/build_drawer.dart';
import '../constants/custom_widget/build_drawer_item.dart';
import '../constants/custom_widget/build_status_card.dart';
import '../helpers/user_helper.dart';
import '../main.dart';

class DrawerItem {
  final AssetImage icon;
  final String title;
  final VoidCallback onTap;

  DrawerItem({required this.icon, required this.title, required this.onTap});
}

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userName = 'Loading...';
  String userEmail = 'Loading...';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  int _selectedIndex = 0;
  Future<void> _loadUserData() async {
    String username = await UserDataHelper.getUserName();
    String email = await UserDataHelper.getUserEmail();

    setState(() {
      userName = username;
      userEmail = email;
    });
  }
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        break;
      case 1:
        break;
      case 2:
        break;
      case 3:
        break;
      case 4:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder:
              (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.black),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
        ),
        title: Text(
          'Dashboard',
          style: TextStyle(
            color: Colors.black,
            fontSize: width * 0.05,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.headset_mic_outlined, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      drawer: buildDrawer(context),

      body: Padding(
        padding: EdgeInsets.all(width * 0.05),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(width * 0.05),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(width * 0.03),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Test List',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: width * 0.02),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '50',
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: width * 0.09,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: width * 0.02),
                          Padding(
                            padding: EdgeInsets.only(bottom: width * 0.02),
                            child: Text(
                              'CALLS',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: width * 0.038,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    width: width * 0.14,
                    height: width * 0.14,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(width * 0.03),
                    ),
                    child: Center(
                      child: Text(
                        'S',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.07,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: width * 0.3),

            DonutChart(
              size: width * 0.4,
              strokeWidth: width * 0.075,
              segments: [
                DonutSegment(value: 22, color: Colors.blue), // Done
                DonutSegment(value: 28, color: Colors.orange), // Pending
                DonutSegment(value: 9, color: Colors.purple), // Schedule
              ],
            ),
            SizedBox(height: width * 0.28),

            Row(
              children: [
                Expanded(
                  child: buildStatusCard(
                    'Pending',
                    '28',
                    'Calls',
                    Colors.orange.shade50,
                    Colors.orange,
                  ),
                ),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: buildStatusCard(
                    'Done',
                    '22',
                    'Calls',
                    Colors.green.shade50,
                    Colors.green,
                  ),
                ),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: buildStatusCard(
                    'Schedule',
                    '09',
                    'Calls',
                    Colors.purple.shade50,
                    Colors.purple,
                  ),
                ),
              ],
            ),
            SizedBox(height: width * 0.04),

            Padding(
              padding: EdgeInsets.only(bottom: width * 0.04),
              child: SizedBox(
                width: double.infinity,
                height: width * 0.14,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Star Calling Now',
                    style: TextStyle(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}

class DonutChart extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final List<DonutSegment> segments;

  const DonutChart({
    Key? key,
    this.size = 200,
    this.strokeWidth = 30,
    required this.segments,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: DonutChartPainter(
          segments: segments,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

class DonutSegment {
  final double value;
  final Color color;
  final String? label;

  DonutSegment({required this.value, required this.color, this.label});
}

class DonutChartPainter extends CustomPainter {
  final List<DonutSegment> segments;
  final double strokeWidth;

  DonutChartPainter({required this.segments, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - (strokeWidth / 2);

    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

    // Calculate total value
    final total = segments.fold<double>(
      0,
      (sum, segment) => sum + segment.value,
    );

    double startAngle = -math.pi / 2;

    for (var segment in segments) {
      final sweepAngle = (segment.value / total) * 2 * math.pi;

      paint.color = segment.color;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );

      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
