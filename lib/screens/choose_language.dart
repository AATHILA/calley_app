import 'package:calley_app/auth/sign_up.dart';
import 'package:flutter/material.dart';

import '../constants/custom_button/select_button.dart';
import '../main.dart';

class ChooseLanguage extends StatefulWidget {
  const ChooseLanguage({super.key});

  @override
  State<ChooseLanguage> createState() => _ChooseLanguageState();
}

class _ChooseLanguageState extends State<ChooseLanguage> {
  String selectedLanguage = 'English';

  final List<Map<String, String>> languages = [
    {'name': 'English', 'native': 'Hi'},
    {'name': 'Hindi', 'native': 'नमस्ते'},
    {'name': 'Bengali', 'native': 'হ্যালো'},
    {'name': 'Kannada', 'native': 'ನಮಸ್ಕಾರ'},
    {'name': 'Punjabi', 'native': 'ਸਤ ਸ੍ਰੀ ਅਕਾਲ'},
    {'name': 'Tamil', 'native': 'வணக்கம்'},
    {'name': 'Telugu', 'native': 'నమస్తే'},
    {'name': 'French', 'native': 'Bonjour'},
    {'name': 'Spanish', 'native': 'Hola'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: width * 0.05),
              Text(
                'Choose Your Language',
                style: TextStyle(
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: width * 0.06),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(width * 0.03),
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: width * 0.03),
                    itemCount: languages.length,

                    itemBuilder: (context, index) {
                      final language = languages[index];
                      final isSelected = selectedLanguage == language['name'];

                      return ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: width * 0.02,
                        ),
                        title: Text(
                          language['name']!,
                          style: TextStyle(
                            fontSize: width * 0.0315,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        subtitle: Text(
                          language['native']!,
                          style: TextStyle(
                            fontSize: width * 0.0271,
                            color: Colors.black54,
                          ),
                        ),
                        trailing: Container(
                          width: width * 0.048,
                          height: width * 0.048,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.black,
                              width: width * 0.004,
                            ),
                            color:
                                isSelected ? Colors.black : Colors.transparent,
                          ),
                          child:
                              isSelected
                                  ? Icon(
                                    Icons.circle,
                                    size: width * 0.023,
                                    color: Colors.white,
                                  )
                                  : null,
                        ),
                        onTap: () {
                          setState(() {
                            selectedLanguage = language['name']!;
                          });
                        },
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: width * 0.04),
              CustomButton(
                text: 'Select',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => RegistrationPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
