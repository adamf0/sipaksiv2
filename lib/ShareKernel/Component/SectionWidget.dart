import 'package:flutter/material.dart';

class SectionWidget extends StatelessWidget {
  const SectionWidget({
    super.key,
    required this.section,
  });

  final FormSection section;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text(
        section.title,
        style: TextStyle(
          fontSize: 18,
          color: Colors.grey.shade600,
        ),
      ),
      leading: Icon(
        (section.isCompleted ?? false)
            ? Icons.check_circle
            : Icons.radio_button_unchecked,
        color: (section.isCompleted ?? false) ? Colors.green : Colors.grey,
      ),
      children: section.withSub
          ? [
              ...section.subSections.map((sub) => ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 0,
                    ),
                    title: Text(
                      sub.title,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    subtitle: sub.content,
                    onTap: () {},
                  )),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                    style: ButtonStyle(
                      foregroundColor:
                          MaterialStateProperty.all<Color>(Colors.blue),
                      overlayColor: MaterialStateProperty.resolveWith<Color?>(
                        (Set<MaterialState> states) {
                          if (states.contains(MaterialState.hovered))
                            return Colors.blue.withOpacity(0.04);
                          if (states.contains(MaterialState.focused) ||
                              states.contains(MaterialState.pressed))
                            return Colors.blue.withOpacity(0.12);
                          return null;
                        },
                      ),
                    ),
                    onPressed: section.onPressed ?? () {},
                    child: Text('Buka')),
              ),
            ]
          : [
              if (section.content != null)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: section.content!),
                    TextButton(
                        style: ButtonStyle(
                          foregroundColor:
                              MaterialStateProperty.all<Color>(Colors.blue),
                          overlayColor:
                              MaterialStateProperty.resolveWith<Color?>(
                            (Set<MaterialState> states) {
                              if (states.contains(MaterialState.hovered))
                                return Colors.blue.withOpacity(0.04);
                              if (states.contains(MaterialState.focused) ||
                                  states.contains(MaterialState.pressed))
                                return Colors.blue.withOpacity(0.12);
                              return null;
                            },
                          ),
                        ),
                        onPressed: section.onPressed ?? () {},
                        child: Text('Buka')),
                  ],
                )
              else
                const SizedBox.shrink(),
            ],
    );
  }
}

class FormSection {
  String title;
  Widget? content;
  bool? isCompleted;
  bool withSub;
  VoidCallback? onPressed;
  List<FormSection> subSections;

  FormSection({
    required this.title,
    this.isCompleted,
    this.content,
    this.withSub = false,
    this.onPressed,
    List<FormSection>? subSections,
  }) : subSections = subSections ?? [];
}
