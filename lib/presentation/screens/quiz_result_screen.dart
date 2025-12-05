import 'package:flutter/material.dart';

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
      ),
      body: ListView.builder(
        itemCount: 10, // Replace with actual quiz results count
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Quiz ${index + 1}'),
            subtitle: Text('Grade: ${index * 10}%'), // Replace with actual grade
          );
        },
      ),
    );
  }
}