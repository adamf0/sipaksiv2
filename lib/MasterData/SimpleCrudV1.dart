import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sipaksi/MasterData/Data/FormInput.dart';
import 'package:sipaksi/MasterData/Data/Repository.dart';
import 'package:sipaksi/ShareKernel/Component/FormTypeInput.dart';
import 'package:sipaksi/ShareKernel/Component/HeadBottomSheet.dart';
import 'package:sipaksi/ShareKernel/Component/InfoRow.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';
import 'package:sipaksi/ShareKernel/Formatter/CurrencyInputFormatter.dart';
import 'package:sipaksi/ShareKernel/Formatter/MoneyFormatter.dart' as mf;
import 'package:sipaksi/ShareKernel/Formatter/NonNegativeInputFormatter.dart';

class SimpleCrudv1 extends StatefulWidget {
  const SimpleCrudv1({
    super.key,
    required this.title,
    required this.formInput,
    required this.targetUrl,
    required this.targetUrlList,
    required this.casterClass,
  });

  final String title;
  final String targetUrl;
  final List<FormInput> formInput;
  final String targetUrlList;
  final JsonCastable casterClass;

  @override
  State<SimpleCrudv1> createState() => _SimpleCrudv1State();
}

class _SimpleCrudv1State extends State<SimpleCrudv1> {
  Map<String, String> formState = {};
  FormTypeInput stateForm = FormTypeInput.Create;
  SlideStatus statusUpdate = SlideStatus.idle;
  List<dynamic> listData = [];

  @override
  void initState() {
    super.initState();
    final repository = Repository();
    listData = repository.source(widget.casterClass);

    for (var input in widget.formInput) {
      formState[input.keyState] = input.type == "rupiah" ? "0" : '';
    }
  }

  bool isValid() {
    return widget.formInput.every((input) {
      final value = formState[input.keyState]?.trim() ?? '';
      if (input.required && input.type == "rupiah") {
        return (mf.parseCurrency(value) ?? 0) > 0;
      }
      return !input.required || value.isNotEmpty;
    });
  }

  void _submit() {
    print("formState: $formState");
    // TODO: integrasi API call
  }

  void _showAction(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (_) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeadBottomSheet(onClose: () => Navigator.pop(context)),
                    ...widget.formInput.map((input) {
                      return FormFieldBuilder(
                        input: input,
                        value: formState[input.keyState] ?? '',
                        onChanged: (val) {
                          setModalState(() {
                            formState[input.keyState] = val;
                          });
                        },
                      );
                    }),
                    SlideToUnlock(
                      status: statusUpdate,
                      enabled: isValid(),
                      onUnlockRequested: _submit,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildItem(dynamic data) {
    final isSingle = widget.formInput.length == 1;
    return isSingle
        ? SingleDataCard(
            data: data,
            input: widget.formInput.first,
            onEdit: () {
              setState(() {
                stateForm = FormTypeInput.Update;
                for (var entry in widget.formInput) {
                  formState[entry.keyState] = entry.type == "rupiah"
                      ? mf.formatRupiahStr(
                          data.toJson()[entry.accessor]?.toString() ?? '')
                      : data.toJson()[entry.accessor]?.toString() ?? '';
                }
                _showAction(context);
              });
            },
          )
        : MultipleDataCard(
            data: data,
            inputs: widget.formInput,
            onEdit: () {
              setState(() {
                stateForm = FormTypeInput.Update;
                for (var entry in widget.formInput) {
                  formState[entry.keyState] = entry.type == "rupiah"
                      ? mf.formatRupiahStr(
                          data.toJson()[entry.accessor]?.toString() ?? '')
                      : data.toJson()[entry.accessor]?.toString() ?? '';
                }
                _showAction(context);
              });
            },
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.blue.shade300,
        centerTitle: true,
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: listData.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) => _buildItem(listData[i]),
        ),
      ),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () => _showAction(context),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// -------------------------
/// Sub Widget: Form Field
/// -------------------------
class FormFieldBuilder extends StatelessWidget {
  const FormFieldBuilder({
    super.key,
    required this.input,
    required this.value,
    required this.onChanged,
  });

  final FormInput input;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final keyboard = switch (input.type) {
      "text" => TextInputType.text,
      "number" => TextInputType.number,
      "rupiah" || "number" => TextInputType.number,
      "multiline" => TextInputType.multiline,
      "email" => TextInputType.emailAddress,
      "url" => TextInputType.url,
      _ => TextInputType.text,
    };

    final formatters = input.type == "rupiah" || input.type == "number"
        ? [NonNegativeInputFormatter(), CurrencyInputFormatter()]
        : <TextInputFormatter>[];

    final maxLine = input.type == "multiline" ? 5 : 1;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Label(title: input.title, requirement: input.required),
          TextFormField(
            //[pr] belum bisa cegah negative input
            initialValue: value,
            keyboardType: keyboard,
            onChanged: onChanged,
            inputFormatters: formatters,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: input.placeholder,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            maxLines: maxLine,
          ),
        ],
      ),
    );
  }
}

/// -------------------------
/// Sub Widget: Single Data
/// -------------------------
class SingleDataCard extends StatelessWidget {
  const SingleDataCard({
    super.key,
    required this.data,
    required this.input,
    required this.onEdit,
  });

  final dynamic data;
  final FormInput input;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final value =
        data.toJson()[input.accessor]?.toString() ?? 'tidak diketahui';
    final content = input.type == "rupiah"
        ? Text(mf.formatRupiahStr(value), style: const TextStyle(fontSize: 12))
        : Text(value, style: const TextStyle(fontSize: 12));

    return Card(
      child: ListTile(
        title: content,
        trailing: Wrap(
          children: [
            IconButton(
              onPressed: onEdit,
              icon: Icon(Icons.edit, color: Theme.of(context).primaryColor),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.delete, color: Colors.red),
            )
          ],
        ),
      ),
    );
  }
}

/// -------------------------
/// Sub Widget: Multiple Data
/// -------------------------
class MultipleDataCard extends StatelessWidget {
  const MultipleDataCard({
    super.key,
    required this.data,
    required this.inputs,
    required this.onEdit,
  });

  final dynamic data;
  final List<FormInput> inputs;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var entry in inputs.asMap().entries) ...[
              InfoRow(
                  icon: entry.value.icon ?? Icons.abc, text: entry.value.title),
              Text(
                entry.value.type == "rupiah"
                    ? mf.formatRupiahStr(
                        data.toJson()[entry.value.accessor]?.toString() ?? '')
                    : data.toJson()[entry.value.accessor]?.toString() ??
                        'tidak diketahui',
                style: const TextStyle(fontSize: 12),
              ),
              if (entry.key != inputs.length - 1) const SizedBox(height: 8),
            ],
            Align(
              alignment: Alignment.bottomRight,
              child: Wrap(
                children: [
                  IconButton(
                    onPressed: onEdit,
                    icon:
                        Icon(Icons.edit, color: Theme.of(context).primaryColor),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.delete, color: Colors.red),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
