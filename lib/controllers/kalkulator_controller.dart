import 'package:flutter/material.dart';
import 'package:get/get.dart';

class KalkulatorController extends GetxController {
  final txtA = TextEditingController();
  final txtB = TextEditingController();
  final hasil = '0'.obs;

  void hitung(String operator) {
    final a = double.tryParse(txtA.text);
    final b = double.tryParse(txtB.text);
    if (a == null || b == null) {
      hasil.value = 'Input tidak valid';
      return;
    }

    final double r;
    switch (operator) {
      case '+':
        r = a + b;
      case '-':
        r = a - b;
      case '*':
        r = a * b;
      case '/':
        if (b == 0) {
          hasil.value = 'Tidak bisa dibagi 0';
          return;
        }
        r = a / b;
      default:
        return;
    }
    hasil.value = r % 1 == 0 ? r.toInt().toString() : r.toString();
  }

  @override
  void onClose() {
    txtA.dispose();
    txtB.dispose();
    super.onClose();
  }
}
