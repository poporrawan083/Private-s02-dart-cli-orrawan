void main() {
  ex2();
}

void ex2() {
  print('--- แบบฝึก 2 ---');
  final totalKg = 25;
  final boxKg = 4;
  // TODO(2): หารปัดเศษทิ้ง (~/) และเศษ (%)
  final boxes = totalKg ~/ boxKg;
  final remainKg = totalKg % boxKg;
  print('ได้ $boxes กล่อง เหลือ $remainKg กก.');
}
