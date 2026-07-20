// 2.5 การแจงนับ Enum
enum OrderStatus { pending, paid, cancelled }

// 2.1 คลาสนามธรรม (Abstract Class)
abstract class MenuItem {
  final String name;
  final double basePrice;

  // 2.5 สมาชิกแบบสถิต (Static Member)
  static int itemCount = 0;

  MenuItem(this.name, this.basePrice) {
    itemCount++;
  }

  double price();

  void show() {
    print('$name ${price()} บาท');
  }
}

// 2.2 การสืบทอด: คลาส Drink
class Drink extends MenuItem {
  int toppings;

  Drink(String name, double basePrice, this.toppings) : super(name, basePrice);

  @override
  double price() {
    return basePrice + (10 * toppings);
  }
}

// 2.2 การสืบทอด: คลาส Food
class Food extends MenuItem {
  String size;

  Food(String name, double basePrice, this.size) : super(name, basePrice);

  @override
  double price() {
    double multiplier;
    switch (size) {
      case 'S':
        multiplier = 1.0;
        break;
      case 'M':
        multiplier = 1.2;
        break;
      case 'L':
        multiplier = 1.5;
        break;
      default:
        multiplier = 1.0;
    }
    return basePrice * multiplier;
  }
}

// 2.4 การห่อหุ้ม (Encapsulation)
class Wallet {
  double _balance;

  Wallet(this._balance);

  // Getter
  double get balance => _balance;

  // Setter มีการตรวจสอบความถูกต้อง
  set balance(double value) {
    if (value < 0) {
      print('ผิดพลาด: ยอดเงินติดลบไม่ได้');
    } else {
      _balance = value;
    }
  }

  bool pay(double amount) {
    if (_balance >= amount) {
      _balance -= amount;
      print('ชำระเงินสำเร็จ');
      return true;
    } else {
      print('ยอดเงินไม่พอ');
      return false;
    }
  }
}

// 2.5 ฟังก์ชันสำหรับแปลง Enum เป็นข้อความภาษาไทย
void printOrderStatus(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      print('สถานะ: รอชำระเงิน');
      break;
    case OrderStatus.paid:
      print('สถานะ: ชำระเงินแล้ว');
      break;
    case OrderStatus.cancelled:
      print('สถานะ: ยกเลิกคำสั่งซื้อ');
      break;
  }
}

void main() {
  // 2.3 พหุสัณฐาน (Polymorphism)
  List<MenuItem> order = [
    Drink('ลาเต้', 55.0, 1),
    Food('ข้าวผัด', 60.0, 'L'),
    Drink('อเมริกาโน่', 45.0, 0),
  ];

  double total = 0;
  for (var item in order) {
    item.show();
    total += item.price();
  }
  print('ยอดรวมทั้งสิ้น: $total บาท');

  print('---');

  // 2.4 ทดสอบ Wallet
  Wallet myWallet = Wallet(300.0);

  myWallet.balance = -50.0;

  if (myWallet.pay(total)) {
    printOrderStatus(OrderStatus.paid);
  } else {
    printOrderStatus(OrderStatus.pending);
  }
  print('ยอดคงเหลือ : ${myWallet.balance} บาท');

  if (myWallet.pay(500.0)) {
    printOrderStatus(OrderStatus.paid);
  } else {
    printOrderStatus(OrderStatus.pending);
  }
  print('ยอดคงเหลือ : ${myWallet.balance} บาท');

  print('---');

  // 2.5 แสดงจำนวนอ็อบเจกต์ที่สร้างผ่านคลาส
  print('จำนวนรายการเมนูที่ถูกสร้าง: ${MenuItem.itemCount}');
}
