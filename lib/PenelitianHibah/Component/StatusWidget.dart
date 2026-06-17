import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianStatus.dart';

class StatusWidget extends StatelessWidget {
  final String label;
  final Icon? icon;
  final Color colorBg;
  final Color colorText;

  const StatusWidget._({
    super.key,
    required this.label,
    this.icon,
    required this.colorBg,
    required this.colorText,
  });

  /// Factory for enum-based status (default usage)
  factory StatusWidget.fromStatus(PenelitianStatus status, {Key? key}) {
    return StatusWidget._(
      key: key,
      label: status.label,
      colorBg: status.colorBg,
      colorText: status.colorText,
    );
  }

  /// Factory for fully custom status
  factory StatusWidget.custom({
    Key? key,
    required String label,
    Icon? icon,
    required Color colorBg,
    required Color colorText,
  }) {
    return StatusWidget._(
      key: key,
      label: label,
      icon: icon,
      colorBg: colorBg,
      colorText: colorText,
    );
  }

  /// Optional: default placeholder (misalnya jika status tidak diketahui)
  factory StatusWidget.defaultStatus({Key? key}) {
    return StatusWidget._(
      key: key,
      label: "Status Tidak Diketahui",
      colorBg: Colors.grey.shade300,
      colorText: Colors.black,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colorBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: (icon != null
          ? Row(
              children: [
                icon ?? Container(),
                SizedBox(width: 5),
                Text(
                  label,
                  style: TextStyle(
                    color: colorText,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            )
          : Text(
              label,
              style: TextStyle(
                color: colorText,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            )),
    );
  }
}
