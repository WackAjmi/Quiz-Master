import 'package:flutter/material.dart';
import 'quiz_solving_screen.dart';
import 'quiz_result_screen.dart';
import 'student_settings_screen.dart';

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({super.key});

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'QuizMaster',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      endDrawer: Drawer(),
      body: Container(
        height: double.infinity,
        color: Colors.grey[400],
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          padding: EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('My Quizzes', style: TextStyle(fontSize: 24)),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const QuizResultScreen(),
                    ),
                  );
                },
                child: const Text('Show Quizzes Results'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StudentSettingsScreen(),
                    ),
                  );
                },
                child: const Text('Settings'),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 64),
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xff2c2c2c),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: TextButton(
              onPressed: () async {
                final quizCode = await showDialog<String>(
                  context: context,
                  builder: (context) {
                    String code = '';
                    return AlertDialog(
                      title: const Text('Enter Quiz Code'),
                      content: TextField(
                        onChanged: (value) => code = value,
                        decoration: const InputDecoration(hintText: 'Quiz Code'),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(null),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(code),
                          child: const Text('Join'),
                        ),
                      ],
                    );
                  },
                );

                if (quizCode != null && quizCode.isNotEmpty) {
                  // Cross-reference quiz code logic here
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizSolvingScreen(quizCode: quizCode),
                    ),
                  );
                }
              },
              child: Text(
                'Join a Quiz',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
