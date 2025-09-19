import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final Color color;
  final Color textColor;
  final bool isOperator;
  final bool isEqual;
  final bool isClear;
  final VoidCallback onPressed;

  const CalculatorButton({
    super.key,
    this.text,
    this.icon,
    required this.color,
    required this.textColor,
    this.isOperator = false,
    this.isEqual = false,
    this.isClear = false,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(isEqual ? 50 : 50),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(isEqual ? 50 : 50),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(isEqual ? 50 : 50),
            ),
            child: Center(
              child: icon != null
                  ? Icon(
                      icon,
                      color: textColor,
                      size: 24,
                    )
                  : Text(
                      text!,
                      style: TextStyle(
                        fontSize: 24,
                        color: textColor,
                        fontWeight: isOperator || isEqual || isClear ? FontWeight.w500 : FontWeight.normal,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}