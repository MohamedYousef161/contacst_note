import 'package:flutter/material.dart.';

class Custombutton extends StatelessWidget {
  final bool isPressed ;
  final VoidCallback onPressed;
  final String text;
  final Color color;

  Custombutton({super.key,
    required this.isPressed,
    required this.text,
    required this.color,
    required this.onPressed,

  }
  );

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isPressed ? 0.95 : 1,
      duration: const Duration(milliseconds: 100),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shadowColor: Colors.black12,
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

