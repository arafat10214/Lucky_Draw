
import 'package:flutter/material.dart';

class buttonOutline extends StatelessWidget {
  const buttonOutline({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey),
      ),
      child: Text(text,
          style: const TextStyle(
              fontSize: 25, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 3, 50, 103))),
    );
  }
}