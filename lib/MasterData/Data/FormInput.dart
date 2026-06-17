import 'package:flutter/material.dart';

class FormInput {
  final String keyState;
  final String title;
  final String accessor;
  final bool required;
  final String placeholder;
  final String type;
  final bool showInList;
  final IconData? icon;

  FormInput({
    required this.keyState,
    required this.title,
    required this.accessor,
    this.required = false,
    this.placeholder = "",
    this.type = "text",
    this.showInList = true,
    this.icon,
  });

  factory FormInput.fromJson(Map<String, dynamic> json) {
    return FormInput(
      keyState: json['keyState'] as String,
      title: json['title'] as String,
      accessor: json['accessor'] as String,
      placeholder: json['placeholder'] as String,
      type: json['placeholder'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'keyState': keyState,
      'title': title,
      'accessor': accessor,
      'placeholder': placeholder,
      'type': type,
    };
  }
}
