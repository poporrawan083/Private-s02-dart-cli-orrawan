// สำหรับมือใหม่: ไฟล์นี้คือ "แม่แบบ" ของสินค้า 1 ชิ้น (class Product) และวิธีสร้างจาก JSON (Product.fromJson) — TODO(1) อยู่ที่นี่
//   - final = กำหนดค่าครั้งเดียวตอนสร้าง · required = ต้องส่งค่านี้เสมอ · this.stock = 0 = ไม่ส่งก็ได้ ใช้ 0
//   - Map<String, dynamic> = ข้อมูล 1 รายการจาก JSON: key เป็นข้อความ ค่าเป็นชนิดใดก็ได้ (dynamic) จึงต้องตรวจชนิดเอง
//   - factory = constructor ที่ตรวจข้อมูลก่อน แล้วเลือกคืน object หรือ throw ได้
//
/// หมวดสินค้าที่รองรับ และหน่วยขายที่รองรับ
const validCategories = {'fruit', 'vegetable', 'herb'};
const validUnits = {'kg', 'กำ', 'ลูก'};

class Product {
  final String id;
  final String name;
  final String category;
  final String unit;
  final double pricePerUnit;
  final int stock;
  final String farmerProvince;
  final int memberDiscountPercent;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.pricePerUnit,
    this.stock = 0,
    this.farmerProvince = 'ไม่ระบุ',
    this.memberDiscountPercent = 0,
  });

  /// สร้าง Product จาก Map ที่ได้จาก jsonDecode
  /// ข้อมูลผิดรูปแบบ → throw FormatException (ดูกติกาในใบงาน)
  factory Product.fromJson(Map<String, dynamic> json) {
    // TODO(1): โค้ดด้านล่างใช้ได้เฉพาะข้อมูลที่ "สมบูรณ์" เท่านั้น ให้แก้ตามกติกาในใบงาน
    //   - pricePerUnit ใน JSON อาจเป็น int (150) หรือ double (45.5) → ใช้ num แล้ว .toDouble()
    //   - ช่องที่ไม่บังคับหายไป → ใช้ค่าเริ่มต้น (?? )
    //   - ข้อมูลเสีย → throw FormatException (ไม่ใช่ปล่อยให้เกิด TypeError)
    // มือใหม่: json['id'] as String = "บอก" Dart ว่าเป็น String — ถ้าข้อมูลจริงไม่ใช่ (เช่น null หรือ "45 บาท") จะ crash ด้วย TypeError
    // แนวทาง: อ่านค่าเก็บในตัวแปรก่อน (final price = json['pricePerUnit'];) → ตรวจด้วย is → ไม่ผ่านให้ throw FormatException('เหตุผล')
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      unit: json['unit'] as String,
      pricePerUnit: json['pricePerUnit'] as double,
      stock: json['stock'] as int,
      farmerProvince: json['farmerProvince'] as String,
      memberDiscountPercent: json['memberDiscountPercent'] as int,
    );
  }

  @override
  // toString = ข้อความที่ได้เมื่อ print(product) (ใช้ในรายงานของ dart run)
  String toString() => '$id $name ${pricePerUnit.toStringAsFixed(2)} บาท/$unit';
}
