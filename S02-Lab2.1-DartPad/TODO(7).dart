void main() {
  ex7();
}

void ex7() {
  print('--- แบบฝึก 7 ---');
  // TODO(7): เรียก priceFor ทั้งแบบไม่มีและมีส่วนลด
  print(priceFor(2, 60).toStringAsFixed(2));
  print(priceFor(2, 60, discountPercent: 10).toStringAsFixed(2));
  print(priceFor(2, 60, discountPercent: 16.6666667).toStringAsFixed(2));
}

// TODO(7)
double priceFor(num kg, num pricePerKg, {double discountPercent = 0}) {
  return kg * pricePerKg * (100 - discountPercent) / 100;
}
