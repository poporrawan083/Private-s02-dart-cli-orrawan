void main() {
  ex1();
}

void ex1() {
  print('--- แบบฝึก 1 ---');
  final fruit = 'มังคุด';
  final weightKg = 3;
  final pricePerKg = 85.50;
  // TODO(1): คำนวณราคามังคุด 3 กก. กิโลกรัมละ 85.50 บาท
  final total = weightKg * pricePerKg;
  print('$fruit $weightKg กก. รวม ${total.toStringAsFixed(2)} บาท');
}
