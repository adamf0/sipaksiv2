import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Data/ActionManager.dart';

class ActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final BuildContext context;
  final ActionColorScheme style;
  final VoidCallback? onClick;

  ActionItem(
      {required this.icon,
      required this.label,
      required this.context,
      required this.style,
      required this.onClick});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // tileColor: Colors.white,
      leading: Icon(icon, color: style.iconColor),
      title: Text(label, style: TextStyle(color: style.textColor)),
      onTap: onClick ??
          () {
            Navigator.pop(this.context);
          },
    );
  }
}
