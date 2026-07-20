// 3.1 ฟังก์ชันดึงข้อมูลแบบ Future
Future<Map<String, dynamic>> fetchOrder(int orderId) async {
  await Future.delayed(Duration(seconds: 2));

  if (orderId <= 0) {
    throw Exception('รหัสคำสั่งซื้อไม่ถูกต้อง');
  }

  return {'id': orderId, 'menu': 'ลาเต้', 'total': 65.0};
}

// 3.3 เครื่องกำเนิดข้อมูลแบบอะซิงโครนัส (Stream)
Stream<String> trackOrder() async* {
  await Future.delayed(Duration(seconds: 1));
  yield 'รับออร์เดอร์แล้ว';

  await Future.delayed(Duration(seconds: 1));
  yield 'กำลังจัดทำ';

  await Future.delayed(Duration(seconds: 1));
  yield 'จัดส่งเรียบร้อย';
}

// 3.2 Main Function และการจัดการ Asynchronous / Exception
void main() async {
  print('เริ่มโหลดข้อมูล...');

  // กรณีรหัสถูกต้อง (สำเร็จ)
  try {
    var orderData = await fetchOrder(7);
    print('ได้ข้อมูลออร์เดอร์: $orderData');
  } catch (e) {
    print('เกิดข้อผิดพลาด: $e');
  } finally {
    print('จบรายการ');

    print('---');
  }

  // กรณีรหัสไม่ถูกต้อง (เกิดข้อผิดพลาด)
  try {
    var orderData = await fetchOrder(0);
    print('ได้ข้อมูลออร์เดอร์: $orderData');
  } catch (e) {
    print('เกิดข้อผิดพลาด: $e');
  } finally {
    print('จบรายการ');

    print('---');
  }

  // 3.3 ติดตามสถานะผ่าน Stream
  await for (var status in trackOrder()) {
    print('สถานะ: $status');
  }
  print('ติดตามสถานะเสร็จสิ้น');
}
