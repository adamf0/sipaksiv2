import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Formatter/MoneyFormatter.dart';

class StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color bgColor;
  final Color textColor;
  final Color iconColor;
  final Widget? extraAction;

  const StatCard(
      {required this.icon,
      required this.value,
      required this.label,
      required this.bgColor,
      this.textColor = Colors.white,
      this.iconColor = Colors.white,
      this.extraAction});

  // Factory constructor to accept amount
  factory StatCard.fromAmount({
    required IconData icon,
    required double amount,
    required String label,
    required Color bgColor,
    Color textColor = Colors.white,
    Color iconColor = Colors.white,
    Widget? extraAction,
  }) {
    String formattedValue = formatAmount(amount);
    return StatCard(
      icon: icon,
      value: formattedValue,
      label: label,
      bgColor: bgColor,
      textColor: textColor,
      iconColor: iconColor,
      extraAction: extraAction,
    );
  }

  // Factory constructor to accept plain text
  factory StatCard.fromText({
    required IconData icon,
    required String text,
    required String label,
    required Color bgColor,
    Color textColor = Colors.white,
    Color iconColor = Colors.white,
    Widget? extraAction,
  }) {
    return StatCard(
      icon: icon,
      value: text,
      label: label,
      bgColor: bgColor,
      textColor: textColor,
      iconColor: iconColor,
      extraAction: extraAction,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 24,
                  color: iconColor, // Corrected to use iconColor
                ),
              ),
              SizedBox(height: 12),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textColor, // Corrected to use textColor
                ),
              ),
              SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
        if (extraAction != null)
          Positioned(
            top: -5,
            right: -5,
            child: extraAction ?? Container(),
          ),
      ],
    );
  }
}
