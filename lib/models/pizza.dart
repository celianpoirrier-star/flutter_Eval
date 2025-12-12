import 'option_item.dart';

class Pizza {
  final int id;
  final String title;
  final String garniture;
  final String image;
  final double price;

  final List<OptionItem> pates;
  final List<OptionItem> tailles;
  final List<OptionItem> sauces;

  OptionItem selectedPate;
  OptionItem selectedTaille;
  OptionItem selectedSauce;

  Pizza(
    this.id,
    this.title,
    this.garniture,
    this.image,
    this.price, {
    List<OptionItem>? pates,
    List<OptionItem>? tailles,
    List<OptionItem>? sauces,
  })  : pates = pates ?? const [
          OptionItem(value: 'fine', label: 'Pâte fine'),
          OptionItem(value: 'epaisse', label: 'Pâte épaisse', supplement: 1),
        ],
        tailles = tailles ?? const [
          OptionItem(value: 'S', label: 'Petite'),
          OptionItem(value: 'M', label: 'Moyenne', supplement: 2),
          OptionItem(value: 'L', label: 'Grande', supplement: 4),
        ],
        sauces = sauces ?? const [
          OptionItem(value: 'tomate', label: 'Tomate'),
          OptionItem(value: 'creme', label: 'Crème', supplement: 0.5),
          OptionItem(value: 'bbq', label: 'BBQ', supplement: 0.5),
        ],
        selectedPate = (pates ?? const [
          OptionItem(value: 'fine', label: 'Pâte fine'),
          OptionItem(value: 'epaisse', label: 'Pâte épaisse', supplement: 1),
        ])[0],
        selectedTaille = (tailles ?? const [
          OptionItem(value: 'S', label: 'Petite'),
          OptionItem(value: 'M', label: 'Moyenne', supplement: 2),
          OptionItem(value: 'L', label: 'Grande', supplement: 4),
        ])[0],
        selectedSauce = (sauces ?? const [
          OptionItem(value: 'tomate', label: 'Tomate'),
          OptionItem(value: 'creme', label: 'Crème', supplement: 0.5),
          OptionItem(value: 'bbq', label: 'BBQ', supplement: 0.5),
        ])[0];

  Pizza.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        title = json['title'],
        garniture = json['garniture'],
        image = json['image'],
        price = (json['price'] is int) ? json['price'].toDouble() : json['price'],
        pates = const [
          OptionItem(value: 'fine', label: 'Pâte fine'),
          OptionItem(value: 'epaisse', label: 'Pâte épaisse', supplement: 1),
        ],
        tailles = const [
          OptionItem(value: 'S', label: 'Petite'),
          OptionItem(value: 'M', label: 'Moyenne', supplement: 2),
          OptionItem(value: 'L', label: 'Grande', supplement: 4),
        ],
        sauces = const [
          OptionItem(value: 'tomate', label: 'Tomate'),
          OptionItem(value: 'creme', label: 'Crème', supplement: 0.5),
          OptionItem(value: 'bbq', label: 'BBQ', supplement: 0.5),
        ],
        selectedPate = const OptionItem(value: 'fine', label: 'Pâte fine'),
        selectedTaille = const OptionItem(value: 'S', label: 'Petite'),
        selectedSauce = const OptionItem(value: 'tomate', label: 'Tomate');

  double get total => price + selectedPate.supplement + selectedTaille.supplement + selectedSauce.supplement;
}

