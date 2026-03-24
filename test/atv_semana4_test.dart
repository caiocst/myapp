import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Calcular médias', () {
    Map<String, List<double>> notas = {};
    Map<String, double> medias = {};

    double media(List<double> numbers) {
      if (numbers.isEmpty) return 0;
      return numbers.reduce((a, b) => a + b) / numbers.length;
    }

    notas.addAll({
      'Maria': [9.0, 8.2],
      'Carla': [7.0, 5.0],
      'Elena': [9.5, 4.2],
      'Luiza': [5.0, 4.8],
    });

    notas.forEach((key, value) {
      medias[key] = media(value);
    });

    expect(medias, {'Maria': 8.6, 'Carla': 6.0, 'Elena': 6.85, 'Luiza': 4.9});
  });
}
