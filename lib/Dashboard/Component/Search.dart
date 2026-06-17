import 'package:flutter/material.dart';

class SearchField extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final Color colorCollapse;
  final TextEditingController? controller;

  const SearchField({
    super.key,
    this.onChanged,
    this.colorCollapse = Colors.grey,
    this.controller,
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: widget.colorCollapse,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: _isFocused
            ? [
                // BoxShadow(
                //   color: Colors.white,
                //   blurRadius: 4,
                //   offset: const Offset(0, 2),
                // ),
              ]
            : [],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            size: 16,
            color: widget.colorCollapse,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              onChanged: widget.onChanged,
              style: TextStyle(
                fontSize: 12,
                color: widget.colorCollapse,
              ),
              decoration: InputDecoration(
                hintText: 'Search...',
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
                hintStyle: TextStyle(color: widget.colorCollapse),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
