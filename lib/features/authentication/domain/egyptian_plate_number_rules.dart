import 'package:flutter/services.dart';

class EgyptianPlateNumberRules {
  const EgyptianPlateNumberRules._();

  static const String allowedLetters =
      '\u0627\u0623\u0625\u0622\u0628\u062C\u062F\u0631\u0633\u0635\u0637\u0639\u0641\u0642\u0644\u0645\u0646\u0647\u0648\u064A';

  static final RegExp _numbersPattern = RegExp(r'^\d{3,4}$');
  static final RegExp _arabicInputPattern = RegExp(r'[\u0621-\u064A\s]');
  static final RegExp _lettersPattern = RegExp(
    '^[\u0627\u0628\u062C\u062F\u0631\u0633\u0635\u0637\u0639\u0641\u0642\u0644\u0645\u0646\u0647\u0648\u064A]{2,3}\$',
  );

  static List<TextInputFormatter> get numberInputFormatters {
    return [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(4),
    ];
  }

  static List<TextInputFormatter> get letterInputFormatters {
    return [
      FilteringTextInputFormatter.allow(_arabicInputPattern),
      LengthLimitingTextInputFormatter(5),
    ];
  }

  static String? validateNumbers(String? value) {
    final numbers = value?.trim() ?? '';

    if (numbers.isEmpty) {
      return 'Numbers are required';
    }

    if (!_numbersPattern.hasMatch(numbers)) {
      return 'Enter 3 or 4 digits';
    }

    return null;
  }

  static String? validateLetters(String? value) {
    final letters = normalizeLetters(value);

    if (letters.isEmpty) {
      return 'Letters are required';
    }

    if (!_lettersPattern.hasMatch(letters)) {
      return 'Enter 2 or 3 Arabic letters';
    }

    return null;
  }

  static String normalizeLetters(String? value) {
    return (value ?? '')
        .replaceAll(' ', '')
        .replaceAll('\u0640', '')
        .replaceAll('\u0623', '\u0627')
        .replaceAll('\u0625', '\u0627')
        .replaceAll('\u0622', '\u0627')
        .trim();
  }

  static String formatPlateNumber({
    required String numbers,
    required String letters,
  }) {
    final formattedLetters = normalizeLetters(letters).split('').join(' ');
    return '${numbers.trim()} $formattedLetters';
  }
}
