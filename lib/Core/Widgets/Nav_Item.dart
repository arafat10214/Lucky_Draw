import 'package:flutter/material.dart';

class NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon,
            color: active ? Colors.blue : Colors.grey),
        Text(
          label,
          style: TextStyle(
              color: active ? Colors.blue : Colors.grey,
              fontSize: 12),
        )
      ],
    );
  }
}