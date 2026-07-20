// 1.1 ค่าคงที่ระดับบนสุด (top-level) ที่ทราบค่าตอนคอมไพล์
const double vatRate = 0.07;

void main() {
  final String shopName = 'Dart Cafe';

  print('ร้าน: $shopName');
  print('อัตราภาษี (vatRate): $vatRate');

  print('---');

  // 1.2 List และ Map แบบระบุชนิดข้อมูลชัดเจน
  List<String> categories = ['เครื่องดื่ม', 'ของคาว', 'ของหวาน'];
  Map<String, int> menu = {
    'ชาไทย': 40,
    'ลาเต้': 55,
    'ข้าวผัด': 60,
    'เค้กส้ม': 45,
  };

  print('หมวดเมนู: $categories');
  print('จำนวนเมนูทั้งหมด: ${menu.length} รายการ');
  print('ราคาลาเต้: ${menu['ลาเต้']} บาท');

  print('---');

  // 1.3 การควบคุมการทำงาน: วนลูปและคัดกรองเมนู
  print('เมนูราคาตั้งแต่ 50 บาทขึ้นไป:');
  for (var entry in menu.entries) {
    if (entry.value >= 50) {
      print('${entry.key} : ${entry.value} บาท');
    }
  }

  print('---');

  // 1.4 การเรียกใช้ฟังก์ชัน calcTotal
  double totalNoDiscount = calcTotal(price: 55, qty: 2);
  print('ยอดสุทธิ (ไม่มีส่วนลด): $totalNoDiscount บาท');

  double totalWithDiscount = calcTotal(price: 55, qty: 2, discount: 10);
  print('ยอดสุทธิ (ส่วนลด 10 บาท): $totalWithDiscount บาท');

  print('---');

  // 1.5 Null Safety
  String? coupon;

  print('ความยาวคูปอง: ${coupon?.length ?? 0}');

  coupon ??= 'NO-COUPON';
  print('คูปองหลังกำหนดค่า: $coupon');
}

// 1.4 ฟังก์ชัน calcTotal ไว้นอก main
double calcTotal({required int price, required int qty, double discount = 0}) {
  return (price * qty - discount) * (1 + vatRate);
}
