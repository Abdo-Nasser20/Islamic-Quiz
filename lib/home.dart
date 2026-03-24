import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/questions.dart';
import 'package:flutter_application_2/question.dart';

// ignore: must_be_immutable
class Home extends StatelessWidget {
  Home({super.key});

  List<String> selectedAnswers = [];

  void addanswer(String answer) {
    selectedAnswers.add(answer);
    if (selectedAnswers.length == questions.length) {
      log(selectedAnswers.toString());
      selectedAnswers = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F3D2E),
              Color(0xFF1B5E20),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/quiz.png',
                fit: BoxFit.contain,
                width: 400,
                color: Colors.white.withOpacity(0.85),
              ),
              const SizedBox(height: 20),
              Text(
                '!أختبر معلوماتك الدينية',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withOpacity(0.85),
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          Question(addanswer, selectedAnswers),
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_right_alt_outlined,size: 35,),
                label: const Text(
                  '!أبدأ الأختبار',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  elevation: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
