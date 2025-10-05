import 'package:calley_app/auth/sign_in.dart';
import 'package:calley_app/helpers/user_helper.dart';
import 'package:calley_app/services/auth_service.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../constants/custom_widget/build_textfield.dart';
import '../constants/custom_widget/custom_text.dart';
import '../main.dart';
import '../models/register_request.dart';
import 'otp_verification.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _mobileController = TextEditingController();
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _mobileController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                 SizedBox(height: width*0.08),
                Container(
                  width: width*0.6,
                  height: width*0.3,
                  child: Image.asset(
                    "assets/images/logo.png",
                    fit: BoxFit.contain,
                  ),
                ),

                SizedBox(height: width*0.06),
                Container(
                  margin: EdgeInsets.symmetric(vertical: width * 0.07),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(width*0.03),
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),

                    ],
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: width*0.05,
                      ),
                      customText(
                        text: 'Welcome!',
                        fontSize: width * 0.1,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Please register to continue',
                        style: TextStyle(
                          fontSize: width*0.04,
                          color: Colors.grey.shade600,
                        ),
                      ),
                       SizedBox(height: width*0.06),
                      buildTextField(
                        hint: 'Name',
                        icon: Icons.person_outline,
                        controller: _nameController,
                      ),
                       SizedBox(height: width*0.02),

                      buildTextField(
                        hint: 'Email address',
                        icon: Icons.mail_outline,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                      ),
                       SizedBox(height: width*0.02),
                      // Password Field
                      buildTextField(
                        hint: 'Password',
                        icon: Icons.lock_outline,
                        controller: _passwordController,
                        isPassword: true,
                      ),
                       SizedBox(height: width*0.02),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: width*0.12,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(width*0.03),
                            border: Border.all(color: Colors.grey.shade400),
                          ),
                          padding:  EdgeInsets.symmetric(
                            horizontal: width*0.03,
                            vertical: width*0.025,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: width*0.036,
                                height: width*0.03,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2),
                                ),
                                child: const Text(
                                  '🇮🇳',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '+91',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.grey.shade800,
                                ),
                              ),
                              const Spacer(),
                            Image.asset('assets/icons/whatsapp.png')
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Mobile Number Field
                      buildTextField(
                        hint: 'Mobile number',
                        icon: Icons.phone_android_outlined,
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 20),
                      // Terms and Conditions
                      Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Checkbox(
                              value: _agreedToTerms,
                              onChanged: (value) {
                                setState(() {
                                  _agreedToTerms = value ?? false;
                                });
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade700,
                                ),
                                children: const [
                                  TextSpan(text: 'I agree to the '),
                                  TextSpan(
                                    text: 'Terms and Conditions',
                                    style: TextStyle(
                                      color: Color(0xFF2563EB),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                          children: [
                            const TextSpan(text: 'Already have an account? '),
                            TextSpan(
                              text: 'Sign In',
                              style: const TextStyle(
                                color: Color(0xFF2563EB),
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => LoginScreen()),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (_agreedToTerms) {
                              final username = _nameController.text.trim();
                              final email = _emailController.text.trim();
                              final password = _passwordController.text.trim();

                              if (username.isEmpty || email.isEmpty || password.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Please fill all fields')),
                                );
                                return;
                              }

                              final request = RegisterRequest(
                                username: username,
                                email: email,
                                password: password,
                              );

                              final authService = AuthService();
                              final response = await authService.registerUser(request);

                              if (response.success) {
                                UserDataHelper.saveUserData(username:  _nameController.text, email: _emailController.text);

                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => OtpVerificationScreen(email: _emailController.text, username: _nameController.text,)));
                              } else {

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(response.message)),
                                );
                              }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please agree to Terms and Conditions'),
                                ),
                              );
                            }
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child:  Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}