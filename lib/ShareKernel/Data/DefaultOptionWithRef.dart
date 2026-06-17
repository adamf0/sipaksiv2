class DefaultOptionWithRef {
  final String uuid;
  final String label;
  final String? ref;

  DefaultOptionWithRef({
    required this.uuid,
    required this.label,
    this.ref,
  });
}
