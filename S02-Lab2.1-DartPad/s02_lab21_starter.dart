// S02 Lab 2.1 — แบบฝึก Dart บน DartPad (starter)
// วิธีใช้: คัดลอกทั้งไฟล์ไปวางใน dartpad.dev แล้วกด Run
// ทำทีละ TODO แล้วเทียบผลลัพธ์กับ "ผลที่ต้องได้" ในใบงาน (ต้องตรงทุกตัวอักษร)

// สำหรับมือใหม่: ไฟล์นี้มี 8 ฟังก์ชัน ex1()–ex8() (แบบฝึกละ 1 ฟังก์ชัน) และ main() ท้ายไฟล์เรียกทุกข้อตามลำดับ
//   - แก้เฉพาะจุดที่มี TODO: บรรทัด print('TODO(n) ...') และค่าที่คืน 'TODO(..)' / -1 / 0 เป็นตัวแทนชั่วคราว ให้แทนด้วยคำตอบ
//   - const = ค่าคงที่ที่โจทย์ให้มา ห้ามแก้ตัวเลข (ใบงานตรวจจากผลลัพธ์ที่พิมพ์ออกมา)
//   - บรรทัดที่ขึ้นต้นด้วย // คือคอมเมนต์ (คำอธิบาย) Dart ไม่รัน
//   - DartPad ไม่บันทึกให้: คัดลอกโค้ดเก็บทุกครั้งที่สลับคนพิมพ์
//
// แบบฝึก 1: ตัวแปร ชนิดข้อมูล และ string interpolation
void ex1() {
  const name = 'มังคุด';
  const pricePerKg = 85.5;
  const kg = 3;
  // มือใหม่: $ชื่อตัวแปร ใช้ได้กับชื่อเดียว ถ้าเป็นนิพจน์ (คูณ, เรียกเมธอด) ต้องครอบด้วย ${...}
  // TODO(1): คำนวณราคารวม แล้วพิมพ์ "มังคุด 3 กก. รวม 256.50 บาท"
  //          (ใช้ $ / ${...} และ toStringAsFixed(2))
  print('TODO(1) $name $pricePerKg $kg');
}

// แบบฝึก 2: หารปัดเศษทิ้ง (~/) และเศษ (%)
void ex2() {
  const totalKg = 25;
  const boxKg = 4;
  // มือใหม่: ~/ = หารแล้วตัดเศษทิ้ง (ได้ int) · % = เศษที่เหลือจากการหาร
  // TODO(2): บรรจุลองกองกล่องละ 4 กก. พิมพ์ "ได้ 6 กล่อง เหลือ 1 กก." (ห้ามพิมพ์ตัวเลขตรง ๆ)
  print('TODO(2) $totalKg $boxKg');
}

// แบบฝึก 3: null safety (?? และ ?.)
// มือใหม่: String? = อาจเป็น null · ?. = เรียกต่อเฉพาะเมื่อไม่ null · ?? = ค่าสำรองเมื่อเป็น null
// => คือฟังก์ชันบรรทัดเดียว: ค่าทางขวาของ => คือค่าที่คืน
// TODO(3a): คืน note ที่ตัดช่องว่างหัวท้ายแล้ว ถ้า note เป็น null ให้คืน 'ไม่มีหมายเหตุ'
String noteText(String? note) => 'TODO(3a)';
// มือใหม่: stock[name] ได้ชนิด int? เพราะชื่อนั้นอาจไม่มีใน Map (ได้ null)
// TODO(3b): คืนจำนวนสต็อกของ name ถ้าไม่มีใน Map ให้คืน 0
int stockOf(Map<String, int> stock, String name) => -1;

void ex3() {
  final stock = {'ทุเรียน': 12, 'สะตอ': 40};
  print(noteText(null));
  print(noteText('  ส่งก่อนเที่ยง  '));
  print(stockOf(stock, 'สะตอ'));
  print(stockOf(stock, 'ลองกอง'));
}

// แบบฝึก 4: List — รวม สูงสุด เรียง (ห้ามทำให้ list เดิมเปลี่ยน)
void ex4() {
  final prices = [120, 45, 80, 35, 150];
  // มือใหม่: fold(ค่าเริ่มต้น, (ผลสะสม, ตัวถัดไป) => ...) รวมค่าทีละตัว
  // sort() แก้ list เดิม (ไม่คืนค่า) จึงต้องคัดลอกก่อนด้วย [...prices] ไม่งั้นบรรทัด "เดิม" จะเรียงไปด้วย
  // TODO(4): หา total ด้วย fold และสร้าง list ใหม่ที่เรียงจากน้อยไปมาก
  print('TODO(4)');
  print('เดิม $prices');
}

// แบบฝึก 5: Map — นับจำนวนรายการต่อจังหวัด
void ex5() {
  final provinces = ['ตรัง', 'สงขลา', 'ตรัง', 'นครศรีธรรมราช', 'ตรัง', 'สงขลา'];
  final count = <String, int>{};
  for (final p in provinces) {
    // มือใหม่: ครั้งแรกที่เจอจังหวัด count[p] ยังไม่มี (ได้ null) จึงต้องใช้ ?? 0 ก่อนบวก 1
    // TODO(5): เพิ่มจำนวนของจังหวัด p ใน count ทีละ 1 (ใช้ ?? 0)
  }
  print(count);
  print('ตรัง: ${count['ตรัง']}');
}

// แบบฝึก 6: Set — ผลผลิตไม่ซ้ำ
void ex6() {
  final shopA = {'ทุเรียน', 'มังคุด', 'สะตอ'};
  final shopB = {'มังคุด', 'ลองกอง', 'สะตอ'};
  // มือใหม่: Set เก็บค่าไม่ซ้ำ ดูเมธอดของ Set ได้ที่ api.dart.dev (ค้นคำว่า Set)
  // TODO(6): พิมพ์ (1) ผลผลิตที่มีทั้งสองร้าน (2) จำนวนผลผลิตทั้งหมดที่ไม่ซ้ำ
  //          (3) ร้าน A มีลองกองหรือไม่
  print('TODO(6) $shopA $shopB');
}

// แบบฝึก 7: ฟังก์ชันที่มี named parameter และค่าเริ่มต้น
// มือใหม่: { } ในวงเล็บพารามิเตอร์ = named parameter (เรียกด้วยชื่อ เช่น kg: 2)
// required = ต้องส่งเสมอ · ถ้าไม่ required ต้องมีค่าเริ่มต้น เช่น int x = 0
// TODO(7): ราคา = kg × pricePerKg × (100 − discountPercent) ÷ 100
//          kg และ pricePerKg ต้องเป็น required, discountPercent ค่าเริ่มต้น 0
double priceFor({required double kg, required double pricePerKg}) => 0;

void ex7() {
  print(priceFor(kg: 2, pricePerKg: 60).toStringAsFixed(2));
  // เมื่อเพิ่ม discountPercent แล้ว ให้ลบ // หน้าบรรทัดถัดไป
  // print(priceFor(kg: 2, pricePerKg: 60, discountPercent: 10).toStringAsFixed(2));
  print(priceFor(pricePerKg: 25, kg: 4).toStringAsFixed(2));
}

// แบบฝึก 8: closure + where/map
// มือใหม่: double Function(double) = ชนิดของ "ฟังก์ชันที่รับ double แล้วคืน double"
// closure = ฟังก์ชันที่คืนออกไปแล้วยัง "จำ" ค่า percent ไว้ได้
// TODO(8a): คืนฟังก์ชันที่ลดราคา percent %
double Function(double) makeDiscounter(int percent) {
  return (price) => price;
}

void ex8() {
  final memberPrice = makeDiscounter(5);
  final prices = [40.0, 120.0, 80.0, 200.0];
  // มือใหม่: where = คัดเฉพาะตัวที่ผ่านเงื่อนไข · map = แปลงทุกตัว · toList() = เก็บผลเป็น List
  // TODO(8b): เลือกเฉพาะราคา ≥ 80 → ลดราคาด้วย memberPrice → แปลงเป็นข้อความ 2 ตำแหน่ง → toList()
  final result = prices.map(memberPrice).toList();
  print(result);
}

// main() = จุดเริ่มของโปรแกรม: วนเรียก ex1–ex8 ตามลำดับ และพิมพ์หัว "--- แบบฝึก n ---" คั่น
void main() {
  final exercises = [ex1, ex2, ex3, ex4, ex5, ex6, ex7, ex8];
  for (var i = 0; i < exercises.length; i++) {
    print('--- แบบฝึก ${i + 1} ---');
    exercises[i]();
  }
}
