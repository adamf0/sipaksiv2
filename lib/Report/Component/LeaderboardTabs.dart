import 'package:flutter/material.dart';

class LeaderboardTabs extends StatelessWidget {
  final int selectedTabIndex;
  final ValueChanged<int> onTabChange;

  const LeaderboardTabs({
    super.key,
    required this.selectedTabIndex,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _TabButton(
          index: 0,
          label: "Semua",
          isSelected: selectedTabIndex == 0,
          onTabChange: onTabChange,
        ),
        _TabButton(
          index: 1,
          label: "Fakultas",
          isSelected: selectedTabIndex == 1,
          onTabChange: onTabChange,
        ),
        _TabButton(
          index: 2,
          label: "Prodi",
          isSelected: selectedTabIndex == 2,
          onTabChange: onTabChange,
        ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  final int index;
  final String label;
  final bool isSelected;
  final ValueChanged<int> onTabChange;

  const _TabButton({
    required this.index,
    required this.label,
    required this.isSelected,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => onTabChange(index),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w300,
        ),
      ),
    );
  }
}
