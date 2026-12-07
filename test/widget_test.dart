import 'package:flutter_test/flutter_test.dart';
import 'package:latihan_flutter/controllers/kalkulator_controller.dart';

void main() {
  test('hitung operator dan format hasil', () {
    final c = KalkulatorController();
    c.txtA.text = '10';
    c.txtB.text = '5';

    c.hitung('+');
    expect(c.hasil.value, '15');
    c.hitung('-');
    expect(c.hasil.value, '5');
    c.hitung('*');
    expect(c.hasil.value, '50');
    c.hitung('/');
    expect(c.hasil.value, '2');

    c.txtB.text = '0';
    c.hitung('/');
    expect(c.hasil.value, 'Tidak bisa dibagi 0');

    c.txtA.text = 'abc';
    c.hitung('+');
    expect(c.hasil.value, 'Input tidak valid');

    c.onClose();
  });
}
