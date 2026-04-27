class CarBrandModel {
  const CarBrandModel({required this.brand, required this.models});

  final String brand;
  final List<String> models;

  factory CarBrandModel.fromJson(Map<String, dynamic> json) {
    final models = json['models'] as List<dynamic>? ?? [];

    return CarBrandModel(
      brand: json['brand'] as String? ?? '',
      models: models.map((model) => model.toString()).toList(),
    );
  }
}
