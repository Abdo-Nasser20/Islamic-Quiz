import 'package:flutter/material.dart';
import 'package:flutter_application_2/result.dart';
import 'answer_button.dart';
import 'data/questions.dart';
import 'package:audioplayers/audioplayers.dart';

final player = AudioPlayer();

void playClick() async {
  await player.setSource(AssetSource('sounds/button-click-sound.mp3'));
  await player.resume();
}

// ignore: must_be_immutable
class Question extends StatefulWidget {
  Question(this.onSelectedanswer, this.selectedAnswers, {super.key});
  final void Function(String) onSelectedanswer;
  List<String> selectedAnswers = [];
  @override
  State<Question> createState() => _QuestionsState();
}

class _QuestionsState extends State<Question> {
  int currentQuestionindex = 0;
  void answerQuestion(String answer) {
    playClick();
    widget.onSelectedanswer(answer);
    if (currentQuestionindex < questions.length - 1) {
      setState(() {
        currentQuestionindex++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Result(widget.selectedAnswers),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionindex];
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.text,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 50,
            ),
            ...currentQuestion.Shuffledanswers.map(
              (e) {
                return Container(
                  margin: const EdgeInsets.all(10.0),
                  child: AnswerButton(
                    answertext: e,
                    onPressed: () => answerQuestion(e),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
