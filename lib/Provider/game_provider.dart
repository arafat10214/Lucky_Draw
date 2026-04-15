import 'dart:math';
import 'package:flutter/material.dart';

class GameProvider extends ChangeNotifier {

  List<int> selected = [];
  List<int> winning = [];

  double wallet = 100;

  /// SELECT NUMBER
  void toggle(int n) {

    if (selected.contains(n)) {
      selected.remove(n);
    } else {
      if (selected.length < 5) {
        selected.add(n);
      }
    }

    notifyListeners();
  }

  /// GENERATE WINNING NUMBER
  void generate() {

    final rand = Random();

    winning.clear();

    while (winning.length < 5) {
      int num = rand.nextInt(50) + 1;

      if (!winning.contains(num)) {
        winning.add(num);
      }
    }

    winning.sort();

    notifyListeners();
  }

  /// MATCH COUNT
  int get match =>
      selected.where((n)=>winning.contains(n)).length;

  /// RESET GAME
  void reset() {
    selected.clear();
    winning.clear();
    notifyListeners();
  }
}