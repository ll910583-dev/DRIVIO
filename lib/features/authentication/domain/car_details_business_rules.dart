class CarDetailsBusinessRules {
  const CarDetailsBusinessRules._();

  static const int minimumCarYear = 2010;
  static const int maximumCarYear = 2026;
  static const int minimumExperienceYears = 1;
  static const int maximumExperienceYears = 10;

  static List<int> get carYears {
    const count = maximumCarYear - minimumCarYear + 1;
    return List.generate(count, (index) => maximumCarYear - index);
  }

  static List<int> get experienceYears {
    const count = maximumExperienceYears - minimumExperienceYears + 1;
    return List.generate(count, (index) => minimumExperienceYears + index);
  }
}
