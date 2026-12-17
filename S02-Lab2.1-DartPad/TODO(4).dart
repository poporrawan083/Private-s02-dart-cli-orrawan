void main() {
  ex4();
}

void ex4() {
  print('--- แบบฝึก 4 ---');
  final prices = [120, 45, 80, 35, 150];
  // TODO(4): รวม สูงสุด และเรียงโดยไม่แก้ list เดิม
  final sum = prices.fold<int>(0, (acc, p) => acc + p);
  final maxPrice = prices.reduce((a, b) => a > b ? a : b);
  final sorted = [...prices]..sort();
  print('รวม $sum บาท');
  print('แพงสุด $maxPrice บาท');
  print('เรียง $sorted');
  print('เดิม $prices');
}
