import 'package:flutter/material.dart';
import 'package:lucky_draw_app/Provider/game_provider.dart';
import 'package:provider/provider.dart';

import 'result_screen.dart';

class BuyTicketScreen extends StatelessWidget {
  const BuyTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = Provider.of<GameProvider>(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Buy Ticket",
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 21, 74, 209),
        ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),

            Card(
              color: Color.fromARGB(255, 255, 255, 255),
              margin: const EdgeInsets.symmetric(horizontal: 20), 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2),
              ),
              child: Center(
                child: Text(
                  "Selected: \n ${game.selected.join(", ")}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 29, 23, 144),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    backgroundColor: Color.fromARGB(255, 21, 74, 209),
                  ),
                  onPressed: () {
                    game.generate();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const ResultScreen()),
                    );
                  },
                  child: const Text("Confirm Purchase", 
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
