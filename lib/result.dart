import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/questions.dart';
import 'package:flutter_application_2/home.dart';
import 'package:flutter_application_2/summary.dart';

class Result extends StatelessWidget {
  const Result(this._selectedAnswers, {super.key});
  final List<String> _selectedAnswers;
  List<Map<String, Object>> get Summarydata {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < _selectedAnswers.length; i++) {
      summary.add(
        {
          'Question_index': i,
          'The_Question': questions[i].text,
          'YourAnswer': _selectedAnswers[i],
          'CorrectAnswer': questions[i].answers[0]
        },
      );
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    int numOfcorrect = Summarydata.where(
        (element) => element['YourAnswer'] == element['CorrectAnswer']).length;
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
              Text(
                'جاوبت $numOfcorrect اسألة صح من ${questions.length} سؤال  ',
                style: TextStyle(
                  color: numOfcorrect >= questions.length / 2
                      ? Colors.green[700]
                      : Colors.red[600],
                  fontSize: 30,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: 20,
              ),
              Summary(Summarydata),
              const SizedBox(height: 20,),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Home(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.restart_alt_outlined,
                  size: 28,
                ),
                label: const Text(
                  '!حاول مرة تانية',
                  style: TextStyle(fontSize: 28),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
