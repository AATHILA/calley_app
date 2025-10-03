import 'package:flutter/material.dart';

import 'main.dart';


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
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(width*0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: width*0.05),
              Text(
                'Choose Your Language',
                style: TextStyle(
                  fontSize: width*0.045,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: width*0.06),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(width*0.03),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListView.separated(
                    padding:  EdgeInsets.symmetric(vertical: width*0.03),
                    itemCount: languages.length,
                    separatorBuilder: (context, index) =>  Divider(
                      height: width*0.001,
                      indent: width*0.05,
                      endIndent: width*0.05,
                    ),
                    itemBuilder: (context, index) {
                      final language = languages[index];
                      final isSelected = selectedLanguage == language['name'];

                      return ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: width*0.04,
                          vertical: width*0.02,
                        ),
                        title: Text(
                          language['name']!,
                          style: TextStyle(
                            fontSize:width*0.0315,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.black87 : Colors.black54,
                          ),
                        ),
                        subtitle: Text(
                          language['native']!,
                          style: TextStyle(
                            fontSize: width*0.0271,
                            color: isSelected ? Colors.black54 : Colors.black38,
                          ),
                        ),
                        trailing: Container(
                          width: width*0.048,
                          height: width*0.048,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF2563EB)
                                  : Colors.grey.shade300,
                              width: width*0.004,
                            ),
                            color: isSelected
                                ? const Color(0xFF2563EB)
                                : Colors.transparent,
                          ),
                          child: isSelected
                              ?  Icon(
                            Icons.circle,
                            size: width*0.023,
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
           SizedBox(height: width*0.04),
              ElevatedButton(
                onPressed: () {
                  // Handle selection
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Selected: $selectedLanguage'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,
                  padding:  EdgeInsets.symmetric(vertical: width*0.033),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(width*0.023),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Select',
                  style: TextStyle(
                    fontSize: width*0.033,
                    fontWeight: FontWeight.w600,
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