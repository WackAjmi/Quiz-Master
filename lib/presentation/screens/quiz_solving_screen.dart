import 'package:flutter/material.dart';
import 'quiz_submission_screen.dart';

class QuizSolvingScreen extends StatelessWidget {
  final String quizCode;

  const QuizSolvingScreen({Key? key, required this.quizCode}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Solve Quiz'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text('Solving quiz with code: $quizCode'),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const QuizSubmissionScreen(),
                ),
              );
            },
            child: const Text('Submit Quiz'),
          ),
        ],
      ),
    );
  }
}