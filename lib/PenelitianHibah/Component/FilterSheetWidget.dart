import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianStatus.dart';

class FilterSheetWidget extends StatefulWidget {
  final Set<PenelitianStatus> selectedOptions;
  final String? initialYear;

  const FilterSheetWidget({
    super.key,
    required this.selectedOptions,
    required this.initialYear,
  });

  @override
  State<FilterSheetWidget> createState() => _FilterSheetWidgetState();
}

class _FilterSheetWidgetState extends State<FilterSheetWidget> {
  late Set<PenelitianStatus> _tempSelectedOptions;
  final TextEditingController _yearController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tempSelectedOptions = Set.from(widget.selectedOptions);
    _yearController.text = widget.initialYear ?? '';
  }

  void _reset() {
    setState(() {
      _tempSelectedOptions.clear();
      _yearController.clear();
    });
  }

  void _apply() {
    Navigator.pop(context, {
      'statuses': _tempSelectedOptions,
      'year': _yearController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: MediaQuery.of(context).viewInsets.top,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Reset and Apply
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: _reset,
                  child: const Text(
                    "Reset",
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 14,
                    ),
                  ),
                ),
                Text(
                  "Filter",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                TextButton(
                  onPressed: _apply,
                  child: const Text(
                    "Apply",
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
            const Text(
              "Tahun",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 8),
            TextFormField(
              controller: _yearController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "misal: 2025",
                hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.grey, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.grey, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
              ),
              maxLines: 1,
            ),
            // Container(
            //   height: 40,
            //   child: TextField(
            //     controller: _yearController,
            //     keyboardType: TextInputType.number,
            //     decoration: InputDecoration(
            //       filled: true,
            //       fillColor: Colors.white,
            //       contentPadding:
            //           const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
            //       border: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(12),
            //         borderSide: const BorderSide(color: Colors.grey, width: 1),
            //       ),
            //       enabledBorder: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(12),
            //         borderSide: const BorderSide(color: Colors.grey, width: 1),
            //       ),
            //       focusedBorder: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(12),
            //         borderSide: const BorderSide(color: Colors.blue, width: 2),
            //       ),
            //     ),
            //   ),
            // ),

            const SizedBox(height: 16),

            const Text(
              "Status",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),

            Expanded(
              child: ListView(
                children: PenelitianStatus.values.map((status) {
                  return CheckboxListTile(
                    title: Text(status.label),
                    value: _tempSelectedOptions.contains(status),
                    onChanged: (bool? value) {
                      setState(() {
                        if (value == true) {
                          _tempSelectedOptions.add(status);
                        } else {
                          _tempSelectedOptions.remove(status);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
