import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:lucky_draw_app/Core/Widgets/Ball.dart';
import 'package:lucky_draw_app/Provider/game_provider.dart';
import 'package:provider/provider.dart';
import 'dart:math';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {

  late ConfettiController controller;

  @override
  void initState() {
    super.initState();

    controller =
        ConfettiController(duration: const Duration(seconds: 3));

    Future.delayed(const Duration(milliseconds: 500), () {

      final game = context.read<GameProvider>();

      if (game.match >= 3) {
        controller.play();
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String todayDate() {
    final now = DateTime.now();
    return "${now.day} ${_month(now.month)}, ${now.year}";
  }

  String _month(int m) {
    const months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec"
    ];
    return months[m-1];
  }

  @override
  Widget build(BuildContext context) {

    final game = context.watch<GameProvider>();

    bool isWin = game.match >= 3;

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Latest Results",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold),
        ),
        leading: const BackButton(color: Colors.black),
      ),

      body: Stack(
        alignment: Alignment.topCenter,
        children: [

          /// CONFETTI
          ConfettiWidget(
            confettiController: controller,
            blastDirection: -pi/2,
            emissionFrequency: 0.05,
            numberOfParticles: 20,
            gravity: 0.2,
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                /// CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.05),
                        blurRadius: 12,
                      )
                    ],
                  ),

                  child: Column(
                    children: [

                      /// WINNING TITLE
                      const Text(
                        "Winning Numbers",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      /// WINNING BALLS
                      Wrap(
                        spacing: 8,
                        children: game.winning.map((n) =>
                            Ball(
                              number: n,
                              isWinning: true,
                            )).toList(),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        todayDate(),
                        style: const TextStyle(
                            color: Colors.grey),
                      ),

                      const SizedBox(height: 20),

                      Divider(color: Colors.grey.shade300),

                      const SizedBox(height: 15),

                      /// YOUR NUMBERS
                      const Text(
                        "Your Numbers",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 15),

                      Wrap(
                        spacing: 8,
                        children: game.selected.map((num){

                          bool match =
                              game.winning.contains(num);

                          return Ball(
                            number: num,
                            isWinning: match,
                            isUser: true,
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 25),

                      /// RESULT ICON
                      Icon(
                        isWin
                            ? Icons.check_circle
                            : Icons.cancel,
                        size: 80,
                        color:
                        isWin ? Colors.green : Colors.red,
                      ),

                      const SizedBox(height: 10),

                      /// RESULT TEXT
                      Text(
                        isWin
                            ? "Congratulations! You Win!"
                            : "Better Luck Next Time",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color:
                          isWin ? Colors.green : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                /// PLAY AGAIN
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: (){
                      game.reset();
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xff2F6BFF),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Play Again",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}