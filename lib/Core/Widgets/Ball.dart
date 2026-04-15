import 'package:flutter/material.dart';

class Ball extends StatelessWidget {

  final int number;
  final bool isWinning;
  final bool isUser;

  const Ball({
    super.key,
    required this.number,
    this.isWinning = false,
    this.isUser = false,
  });

  @override
  Widget build(BuildContext context) {

    Color bgColor;
    Color textColor;

    /// 🟦 WINNING NUMBER (Always Blue)
    if (!isUser && isWinning) {
      bgColor = const Color(0xff2F6BFF);
      textColor = Colors.white;
    }

    /// 🟧 USER MATCHED NUMBER
    else if (isUser && isWinning) {
      bgColor = const Color(0xffF59E0B);
      textColor = Colors.white;
    }

    /// ⚪ USER NOT MATCHED
    else {
      bgColor = Colors.white;
      textColor = Colors.black87;
    }

    return Container(
      width: 45,
      height: 45,
      alignment: Alignment.center,
      margin: const EdgeInsets.symmetric(horizontal: 4),

      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor,
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 5,
          )
        ],
      ),

      child: Text(
        number.toString().padLeft(2, '0'),
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: textColor,
        ),
      ),
    );
  }
}