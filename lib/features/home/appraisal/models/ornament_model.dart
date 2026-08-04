class OrnamentModel {
  final String category;
  final double weight;
  final String purity;
  final String notes;

  OrnamentModel({
    required this.category,
    required this.weight,
    required this.purity,
    required this.notes,
  });

  OrnamentModel copyWith({
    String? category,
    double? weight,
    String? purity,
    String? notes,
  }) {
    return OrnamentModel(
      category: category ?? this.category,
      weight: weight ?? this.weight,
      purity: purity ?? this.purity,
      notes: notes ?? this.notes,
    );
  }
}