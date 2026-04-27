import 'dart:io';
import 'dart:typed_data';

import 'package:drivio/features/authentication/domain/car_details_business_rules.dart';
import 'package:drivio/features/authentication/data/data_source/car_details_local_data_source.dart';
import 'package:drivio/features/authentication/data/model/car_brand_model.dart';
import 'package:drivio/features/authentication/presentation/manager/transmission_type.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class InstructorCarDetailsController extends ChangeNotifier {
  InstructorCarDetailsController({
    required CarDetailsLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final CarDetailsLocalDataSource _localDataSource;
  final ImagePicker _imagePicker = ImagePicker();

  bool isLoading = false;
  String? errorMessage;
  String? selectedBrand;
  String? selectedModel;
  int? selectedYear;
  int? selectedExperienceYears;
  TransmissionType transmissionType = TransmissionType.manual;
  File? carPhotoFile;
  Uint8List? carPhotoBytes;
  List<CarBrandModel> cars = [];

  List<String> get brands => cars.map((car) => car.brand).toList();

  List<String> get models {
    final selectedCar = cars.where((car) => car.brand == selectedBrand);
    if (selectedCar.isEmpty) return [];

    return selectedCar.first.models;
  }

  List<int> get years => CarDetailsBusinessRules.carYears;

  List<int> get experienceYears => CarDetailsBusinessRules.experienceYears;

  Future<void> loadCars() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      cars = await _localDataSource.fetchCarBrands();
    } catch (_) {
      errorMessage = 'Unable to load car brands.';
    }

    isLoading = false;
    notifyListeners();
  }

  void selectBrand(String brand) {
    selectedBrand = brand;
    selectedModel = null;
    notifyListeners();
  }

  void selectModel(String model) {
    selectedModel = model;
    notifyListeners();
  }

  void selectYear(int year) {
    selectedYear = year;
    notifyListeners();
  }

  void selectExperienceYears(int years) {
    selectedExperienceYears = years;
    notifyListeners();
  }

  void selectTransmission(TransmissionType type) {
    transmissionType = type;
    notifyListeners();
  }

  Future<void> pickCarPhoto() async {
    final pickedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (pickedImage == null) return;

    carPhotoFile = File(pickedImage.path);
    carPhotoBytes = await pickedImage.readAsBytes();
    notifyListeners();
  }

  bool get hasRequiredSelections {
    return selectedBrand != null &&
        selectedModel != null &&
        selectedYear != null &&
        selectedExperienceYears != null &&
        carPhotoFile != null;
  }
}
