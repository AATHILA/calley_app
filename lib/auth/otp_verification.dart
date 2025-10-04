import 'dart:convert';
import 'package:calley_app/screens/testpage.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/custom_widget/custom_text.dart';
import '../helpers/user_helper.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String email;
  final String username;


  const OtpVerificationScreen({Key? key, required this.email, required this.username,})
    : super(key: key);

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController _pinController = TextEditingController();
  bool _isLoading = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _sendOtp();
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse("https://mock-api.calleyacd.com/api/auth/send-otp"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": widget.email}),
      );

      if (response.statusCode == 200) {
        setState(() {
          _errorMessage = "";
        });
      } else {
        setState(() {
          _errorMessage = "Failed to send OTP. Try again.";
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Error: $e";
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> saveUserData(String username, String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', username);
    await prefs.setString('user_email', email);
    await prefs.setBool('is_logged_in', true);
  }

  Future<void> _verifyOtp() async {
    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse("https://mock-api.calleyacd.com/api/auth/verify-otp"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": widget.email, "otp": _pinController.text}),
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print(response.body);

        String userName = responseData['username'] ?? responseData['user']?['username'] ?? 'User';
        String userEmail = responseData['email'] ?? widget.email;
        await UserDataHelper.saveUserData(username: userName, email: userEmail);

        String savedName = await UserDataHelper.getUserName();
        print('Verified saved name: $savedName');

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => TestPage()),
        );
      } else {
        setState(() {
          _errorMessage = "Invalid OTP. Please try again.";
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Error: $e";
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              Image.asset(
                "assets/images/logo.png",
                width: width * 0.5,
                fit: BoxFit.contain,
              ),

              SizedBox(height: width * 0.2),

              customText(
                text: 'Email OTP \nVerification',
                fontSize: width * 0.1,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),

              SizedBox(height: width * 0.03),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "Please ensure that the email id mentioned is valid \n  as we have send an OTP to your email",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: width * 0.04,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),

              SizedBox(height: width * 0.08),

              Pinput(
                length: 6,
                controller: _pinController,
                defaultPinTheme: PinTheme(
                  width: width * 0.12,
                  height: width * 0.12,
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.02),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                ),
              ),

              if (_errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    _errorMessage,
                    style: TextStyle(color: Colors.red, fontSize: width * 0.03),
                  ),
                ),
              SizedBox(height: width * 0.03),
              Text(
                "${widget.email}?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: width * 0.045, color: Colors.black),
              ),

              SizedBox(height: width * 0.7),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Didn't receive OTP code? ",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: width * 0.045,
                    ),
                  ),
                  GestureDetector(
                    onTap: _isLoading ? null : _sendOtp,
                    child: Text(
                      "Resend OTP",
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.w600,
                        fontSize: width * 0.045,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: width * 0.02),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                child: SizedBox(
                  width: double.infinity,
                  height: width * 0.15,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(width * 0.03),
                      ),
                    ),
                    onPressed: _isLoading ? null : _verifyOtp,
                    child:
                        _isLoading
                            ? const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            )
                            : Text(
                              "Verify",
                              style: TextStyle(
                                fontSize: width * 0.045,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
