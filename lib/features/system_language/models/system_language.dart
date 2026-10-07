// One row of the System Language sheet: the language's name, its round flag and
// whether it is the language in use.
class SystemLanguage {
  const SystemLanguage({
    required this.name,
    required this.flagAsset,
    this.isSelected = false,
  });

  final String name;
  final String flagAsset;
  final bool isSelected;
}
