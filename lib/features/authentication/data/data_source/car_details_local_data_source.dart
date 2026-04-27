import 'dart:convert';

import 'package:drivio/features/authentication/data/model/car_brand_model.dart';
import 'package:flutter/services.dart';

class CarDetailsLocalDataSource {
  const CarDetailsLocalDataSource();

  Future<List<CarBrandModel>> fetchCarBrands() async {
    final response = await rootBundle.loadString('assets/json/cars.json');
    final carsJson = jsonDecode(response) as List<dynamic>;

    return carsJson
        .map((json) => CarBrandModel.fromJson(json as Map<String, dynamic>))
        .where((car) => car.brand.isNotEmpty)
        .toList();
  }
}
