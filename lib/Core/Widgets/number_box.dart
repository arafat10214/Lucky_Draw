import 'package:flutter/material.dart';

class NumberBox extends StatelessWidget {
  final int num;
  final bool selected;
  final VoidCallback onTap;

  const NumberBox({
    super.key,
    required this.num,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),

        decoration: BoxDecoration(
          color: selected ? const Color(0xff2F6BFF) : const Color(0xffF1F5F9),
          borderRadius: BorderRadius.circular(8),

          border: Border.all(
            color: selected
                ? const Color(0xff2F6BFF)
                : const Color.fromARGB(255, 170, 164, 164),
            width: 1,
          ),
        ),

        alignment: Alignment.center,

        child: Text(
          num.toString().padLeft(2, '0'),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: selected ? const Color.fromARGB(255, 255, 248, 248) :Color.fromARGB(255, 5, 34, 109),
          ),
        ),
      ),
    );
  }
}