import 'package:flutter/material.dart';

class BottomNavbarItem extends StatelessWidget {
  const BottomNavbarItem({super.key, required this.icon, required this.isActive, required this.text});
  final IconData icon;
  final String text;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon,
            size: 24, color: isActive ? Colors.teal : Colors.grey),
        Text(text,
          style: TextStyle(
              fontSize: 12,
              fontWeight: isActive?FontWeight.bold:FontWeight.w300,
              color: isActive ? Colors.teal : Colors.grey),),
      ],
    );
  }
}
