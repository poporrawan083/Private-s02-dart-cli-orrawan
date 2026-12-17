void main() {
  ex3();
}

void ex3() {
  print('--- แบบฝึก 3 ---');
  final stock = {'มังคุด': 40, 'สะตอ': 15};
  // TODO(3a): noteText
  print(noteText(null));
  print(noteText('  ส่งก่อนเที่ยง  '));
  // TODO(3b): stockOf
  print(stockOf(stock, 'มังคุด'));
  print(stockOf(stock, 'ลองกอง'));
}

// TODO(3a)
String noteText(String? note) {
  return note?.trim() ?? 'ไม่มีหมายเหตุ';
}

// TODO(3b)
int stockOf(Map<String, int> stock, String item) {
  return stock[item] ?? 0;
}
