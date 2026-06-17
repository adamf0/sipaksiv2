class PenilaianModel {
  final String key;
  final String val;
  String? selected;
  late List<String> targetIn;

  PenilaianModel({
    required this.key,
    required this.val,
    this.selected,
    this.targetIn = const [],
  });
}
