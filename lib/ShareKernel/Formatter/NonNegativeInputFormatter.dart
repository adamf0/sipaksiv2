import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NonNegativeInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.contains('-')) {
      return oldValue;
    }
    return newValue;
  }
}
