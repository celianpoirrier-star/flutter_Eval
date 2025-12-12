/// Représente une option sélectionnable (pâte, taille, sauce)
class OptionItem {
  final String value; 
  final String label; 
  final double supplement; 

  const OptionItem({
    required this.value,
    required this.label,
    this.supplement = 0,
  });
}
