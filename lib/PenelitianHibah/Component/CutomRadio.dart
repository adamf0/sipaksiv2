import 'package:flutter/material.dart';

class EmptyCustomRadio extends StatelessWidget {
  const EmptyCustomRadio({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class CustomRadio<T> extends StatelessWidget {
  final List<T> options;
  final T? selected;
  final void Function(T) onSelected;
  final String Function(T) getLabel;
  final String Function(T) getUuid;

  const CustomRadio({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
    required this.getLabel,
    required this.getUuid,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: options.map((item) {
          bool isSelected =
              selected != null && getUuid(selected!) == getUuid(item);

          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue.shade400 : Colors.transparent,
              border: Border.all(
                color: isSelected ? Colors.blue.shade400 : Colors.grey.shade500,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: InkWell(
              onTap: () => onSelected(item),
              child: isSelected
                  ? Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        Text(
                          getLabel(item),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontSize: 12,
                          ),
                        ),
                        Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 16,
                        ),
                      ],
                    )
                  : Text(
                      getLabel(item),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontSize: 12,
                      ),
                    ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
