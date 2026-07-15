void main() {
  String shopname = " Dart Shop";
  print("ร้าน:$shopname");
  print("อัตราภาษี(vat rate): ${vatRate()}");
  print('---');

  List<String> menuCategories = ['อาหารจานเดียว', 'เครื่องดื่ม', 'ของหวาน'];

  Map<String, int> menu = {
    "ข้าวผัด": 60,
    "ลาเต้": 55,
    "ผัดไทย": 40,
    "ชาเขียว": 45,
  };

  print(menuCategories);
  print("จำนวนเมนูทั้งหมด: ${menu.length} รายการ");
  String selectedMenu = 'ลาเต้';
  print('ราคา$selectedMenu : ${menu[selectedMenu]} บาท');
  print('---');
  print("ราคาเมนูตั้งแต่ 50 บาทขึ้นไป");
  for (var menus in menu.entries) {
    if (menus.value > 50) {
      print("${menus.key} ราคา ${menus.value} บาท");
    }
  }
  print('---');

  var price1 = calcTotal(115, 2, 10);
  print('ยอดสุทธิ (ไม่มีส่วนลด):  $price1 บาท');

  var price2 = calcTotal(115, 2, 10);
  print('ยอดสุทธิ (ส่วนลด10บาท):  $price2 บาท');

  print('---');
}

double vatRate() {
  double vat = 0.07;
  return vat;
}

double calcTotal(int price, int qty, double discount) {
  return (price * qty - discount) * (1 + vatRate());
}
