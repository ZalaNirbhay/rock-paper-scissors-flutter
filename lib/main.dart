import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rock Paper Scissor Game',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F1A),
      ),
      home: const MyHomePage(title: 'Rock Paper Scissor Game'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String userChoice = "";
  String compChoice = "";
  int userScore = 0;
  int compScore = 0;
  String message = "Make Your Move";

  String genCompChoice() {
    final List<String> options = ["rock", "paper", "scissors"];
    final int randomIndex = Random().nextInt(3);
    return options[randomIndex];
  }

  void reset() {
    setState(() {
      userScore = 0;
      compScore = 0;
      userChoice = "";
      compChoice = "";
      message = "Make Your Move";
    });
  }

  void playGame(String choice) {
    setState(() {
      userChoice = choice;
      compChoice = genCompChoice();

      if (userChoice == compChoice) {
        message = "It's a Draw!";
      } else if (userChoice == "rock" && compChoice == "scissors" ||
          userChoice == "paper" && compChoice == "rock" ||
          userChoice == "scissors" && compChoice == "paper") {
        userScore++;
        message = "🔥 You Win!";
      } else {
        compScore++;
        message = "🤖 Computer Wins!";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rock Paper Scissors"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),

            /// Title
            const Text(
              "CHOOSE YOUR MOVE",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 25),

            /// Game Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _gameButton("rock", "assets/images/rock.png"),
                _gameButton("paper", "assets/images/paper.png"),
                _gameButton("scissors", "assets/images/scissors.png"),
              ],
            ),

            const SizedBox(height: 35),

            /// Result Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white.withOpacity(0.05),
                border: Border.all(color: Colors.white24),
              ),
              child: Column(
                children: [
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "You: ${userChoice.toUpperCase()}  |  CPU: ${compChoice.toUpperCase()}",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// Score Panel
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _scoreCard("YOU", userScore, Colors.cyanAccent),
                _scoreCard("CPU", compScore, Colors.redAccent),
              ],
            ),

            const Spacer(),

            /// Reset Button
            SizedBox(
              height: 50,
              width: 180,
              child: ElevatedButton(
                onPressed: reset,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "RESTART GAME",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// Modern Game Button
  Widget _gameButton(String choice, String imagePath) {
    return GestureDetector(
      onTap: () => playGame(choice),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 100,
        width: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [Color(0xFF6A5AE0), Color(0xFF8E7CFF)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(0.5),
              blurRadius: 12,
              spreadRadius: 1,
              offset: const Offset(0, 6),
            ),
          ],gi
        ),
        child: Image.asset(imagePath),
      ),
    );
  }

  /// Score Card
  Widget _scoreCard(String title, int score, Color color) {
    return Container(
      height: 100,
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.05),
        border: Border.all(color: color),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(fontSize: 18, color: color)),
          const SizedBox(height: 8),
          Text(
            score.toString(),
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
