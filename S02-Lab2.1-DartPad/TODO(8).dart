void main() {
  ex8();
}

void ex8() {
  print('--- แบบฝึก 8 ---');
  final rawPrices = [120, 45, 80, 35, 200];
  // TODO(8a) & (8b): closure + where/map
  final memberPrice = makeDiscounter(5);
  final result = rawPrices
      .where((p) => p >= 80)
      .map((p) => memberPrice(p.toDouble()).toStringAsFixed(2))
      .toList();
  print(result);
}

// TODO(8a)
double Function(double) makeDiscounter(double percent) {
  return (double price) => price * (100 - percent) / 100;
}
