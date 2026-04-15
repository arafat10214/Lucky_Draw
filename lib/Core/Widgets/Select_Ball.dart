import 'package:flutter/material.dart';


class SelectedBall extends StatelessWidget {
  final int number;

  const SelectedBall({required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Color(0xffFBBF24), Color(0xffF59E0B)],
        ),
      ),
      child: Text(
        number.toString(),
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}