import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../constants/custom_button/select_button.dart';
import '../helpers/user_helper.dart';
import 'dashboard.dart';
import '../main.dart';

class TestPage extends StatefulWidget {
  @override
  _TestPageState createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  String userName = 'Loading...';
  String userEmail = 'Loading...';

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _controller = VideoPlayerController.asset(
        'assets/videos/Flutter_Machine_Test.mp4',
      )
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
      });
  }
  Future<void> _loadUserData() async {
    String username = await UserDataHelper.getUserName();
    String email = await UserDataHelper.getUserEmail();

    setState(() {
      userName = username;
      userEmail = email;
    });
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: width * 0.25,
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.transparent,
                    radius: width * 0.089,

                    child: Image.asset('assets/images/profile.png'),
                  ),
                  SizedBox(width: width * 0.01),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Hello ${UserDataHelper.toBeginningSentence(userName)}",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.04,
                        ),
                      ),
                      Text(
                        "Calley Personal",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: width * 0.05,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: width * 0.03),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Color(0xFF1E345F),
                    borderRadius: BorderRadius.circular(width * 0.03),
                  ),
                  child: Text(
                    "If you are here for the first time then ensure that \nyou have uploaded the list to call from calley Web \n      Panel hosted on https://app.getcalley.com",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: width * 0.045,
                    ),
                  ),
                ),
                Positioned(
                  top: width * 0.194,
                  left: 0,
                  right: 0,
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.03),
                    height: width * 0.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(width * 0.03),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child:
                          _isInitialized
                              ? Stack(
                                alignment: Alignment.center,
                                children: [
                                  AspectRatio(
                                    aspectRatio: _controller.value.aspectRatio,
                                    child: VideoPlayer(_controller),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      _controller.value.isPlaying
                                          ? Icons.pause_circle_filled
                                          : Icons.play_circle_fill,
                                      size: 64,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _controller.value.isPlaying
                                            ? _controller.pause()
                                            : _controller.play();
                                      });
                                    },
                                  ),
                                ],
                              )
                              : Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ),
              ],
            ),

            Spacer(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                children: [
                  Container(
                    height: width * 0.12,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green),
                      borderRadius: BorderRadius.circular(width * 0.02),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Image.asset('assets/images/wtsp.png'),
                  ),
                  SizedBox(width: width * 0.02),
                  // Start Calling Button
                  Expanded(
                    child: CustomButton(
                      text: 'Star Calling Now',
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => DashBoard()),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
