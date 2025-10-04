import 'package:flutter/material.dart';

import '../constants/custom_button/select_button.dart';
import '../constants/custom_widget/list_drawer.dart';
import '../helpers/user_helper.dart';

class DashBoard extends StatefulWidget {

  const DashBoard({Key? key}) : super(key: key);

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {
  String userName = 'User';
  String userEmail ='';

  Future<void> _loadUserData() async {
    String username = await UserDataHelper.getUserName();
    String email = await UserDataHelper.getUserEmail();

    setState(() {
      userName = username;
      userEmail = email;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.menu, color: Colors.black),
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
            icon: Icon(Icons.headset_mic_outlined, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.notifications_active_outlined,
              color: Colors.black,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: width * 0.08),
            Container(
              margin: EdgeInsets.all(width * 0.04),
              padding: EdgeInsets.all(width * 0.04),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(width * 0.03),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: width * 0.08,
                    backgroundColor: Colors.transparent,
                    child: Image.asset(
                      'assets/images/profile.png',
                      height: width * 0.2,
                      width: width * 0.5,
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello $userName',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: width * 0.04,
                        ),
                      ),
                      Text(
                        'Welcome to Calley!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: width * 0.03),
            Container(
              margin: EdgeInsets.symmetric(horizontal: width * 0.04),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: height * 0.015),
                    decoration: BoxDecoration(
                      color: Color(0xFF1E3A5F),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    child: Text(
                      'LOAD NUMBER TO CALL',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(width * 0.04),
                    child: Column(
                      children: [
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: width * 0.038,
                              color: Colors.black87,
                              height: 1.5,
                            ),
                            children: [
                              TextSpan(text: 'Visit '),
                              TextSpan(
                                text: 'https://app.getcalley.com',
                                style: TextStyle(
                                  color: Color(0xFF2B6BF3),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(
                                text:
                                    ' to upload numbers that you wish to call using Calley Mobile App.',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: height * 0.05),

                        Container(
                          height: height * 0.25,
                          child: Image.asset(
                            'assets/images/image_dashboard.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Color(0xFFE8F0FF),
                                child: Icon(
                                  Icons.upload_file,
                                  size: width * 0.2,
                                  color: Color(0xFF2B6BF3),
                                ),
                              );
                            },
                          ),
                        ),

                        SizedBox(height: height * 0.04),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.03,
                            vertical: width * 0.05,
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: width * 0.13,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.green),
                                  borderRadius: BorderRadius.circular(
                                    width * 0.02,
                                  ),
                                ),
                                padding: EdgeInsets.all(10),
                                child: Image.asset('assets/images/wtsp.png'),
                              ),
                              SizedBox(width: width * 0.02),

                              Expanded(
                                child: CustomButton(
                                  text: 'Star Calling Now',
                                  onPressed: () {
                                    showCallingListsDrawer(context);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.1),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(width * 0.06),
            topRight: Radius.circular(width * 0.06),
          ),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.2),
              blurRadius: width * 0.01,
              spreadRadius: 2,
              offset: const Offset(0, -6),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF2B6BF3),
          unselectedItemColor: Colors.grey,
          currentIndex: 0,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset('assets/icons/btm_nvgtn/home.png'),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/icons/btm_nvgtn/person.png'),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Container(
                width: width * 0.15,
                height: width * 0.12,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * 0.05),
                  color: Color(0xFF2B6BF3),
                ),
                child: Image.asset('assets/icons/btm_nvgtn/play_button.png'),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/icons/btm_nvgtn/call_log.png'),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/icons/btm_nvgtn/calendar.png'),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}
