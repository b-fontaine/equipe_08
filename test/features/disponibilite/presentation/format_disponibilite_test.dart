// Tests de la mise en forme des chiffres de la disponibilité, à la française.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/disponibilite/presentation/format_disponibilite.dart';

void main() {
  group('formaterTaux, cas par cas', () {
    const cas = [
      (taux: 390 / 450, attendu: '86,7 %'),
      (taux: 450 / 480, attendu: '93,8 %'),
      (taux: 1.0, attendu: '100,0 %'),
      (taux: 0.0, attendu: '0,0 %'),
      (taux: null, attendu: 'non calculable'),
    ];

    for (final c in cas) {
      test('${c.taux} s’affiche « ${c.attendu} »', () {
        expect(formaterTaux(c.taux), c.attendu);
      });
    }
  });

  test('une durée s’affiche en minutes entières', () {
    expect(formaterMinutes(const Duration(minutes: 450)), '450 min');
  });
}
