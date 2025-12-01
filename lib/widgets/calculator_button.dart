import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final Color? color;
  final VoidCallback onPressed;
  
  const CalculatorButton({
    super.key,
    required this.text,
    this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isOperator = ['+', '-', '×', '÷', '='].contains(text);
    final isSpecial = ['C', 'CE', '⌫', '+/-', '%'].contains(text);
    
    Color buttonColor = color ?? Theme.of(context).cardColor;
    Color textColor = Colors.black;
    
    if (color != null) {
      textColor = Colors.white;
    } else if (isOperator) {
      buttonColor = Colors.orange;
      textColor = Colors.white;
    } else if (isSpecial) {
      buttonColor = Colors.grey[300]!;
    }

    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
          padding: const EdgeInsets.all(0),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}