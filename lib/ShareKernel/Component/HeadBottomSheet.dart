import 'package:flutter/material.dart';

class HeadBottomSheet extends StatelessWidget {
  const HeadBottomSheet({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Drag handle di tengah (dengan Expanded)
        Expanded(
          child: Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),

        // Tombol close di kanan
        IconButton(
          onPressed: onClose,
          icon: Icon(Icons.close, color: Theme.of(context).primaryColor),
        ),
      ],
    );
  }
}
