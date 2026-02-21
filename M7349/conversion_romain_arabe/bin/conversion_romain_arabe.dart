import 'dart:io';

void main() {
  print("Choisissez une option :");
  print("1. Arabe vers Romain");
  print("2. Romain vers Arabe");

  String? choix = stdin.readLineSync();

  if (choix == "1") {
    print("Entrez un nombre (1 - 3999) :");
    int number = int.parse(stdin.readLineSync()!);

    if (number < 1 || number > 3999) {
      print("Erreur : nombre hors limite (1 - 3999)");
    } else {
      print("Résultat : ${arabicToRoman(number)}");
    }

  } else if (choix == "2") {
    print("Entrez un chiffre romain :");
    String roman = stdin.readLineSync()!.toUpperCase();

    int result = romanToArabic(roman);

    if (result == -1 || result > 3999) {
      print("Erreur : chiffre romain invalide");
    } else {
      print("Résultat : $result");
    }

  } else {
    print("Choix invalide");
  }
}

String arabicToRoman(int number) {
  Map<int, String> romanMap = {
    1000: "M",
    900: "CM",
    500: "D",
    400: "CD",
    100: "C",
    90: "XC",
    50: "L",
    40: "XL",
    10: "X",
    9: "IX",
    5: "V",
    4: "IV",
    1: "I"
  };

  String result = "";

  romanMap.forEach((value, symbol) {
    while (number >= value) {
      result += symbol;
      number -= value;
    }
  });

  return result;
}

int romanToArabic(String roman) {
  Map<String, int> romanMap = {
    "I": 1,
    "V": 5,
    "X": 10,
    "L": 50,
    "C": 100,
    "D": 500,
    "M": 1000
  };

  int total = 0;

  for (int i = 0; i < roman.length; i++) {
    if (!romanMap.containsKey(roman[i])) {
      return -1; // caractère invalide
    }

    int current = romanMap[roman[i]]!;
    int next = 0;

    if (i + 1 < roman.length) {
      next = romanMap[roman[i + 1]] ?? 0;
    }

    if (current < next) {
      total -= current;
    } else {
      total += current;
    }
  }

  return total;
}