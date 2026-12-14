class Product {
  //fields
  final String id;
  final String name;
  final double price;
  final int stock;

  //constructor
  Product(
    {required this.id,
    required this.name,
    required this.price,
    this.stock = 0,

  });

  //String and toString() method
  String shippingLabel(){
    return price >= 1000 ? "ส่งฟรี" : "ค่าส่ง 50 บาท";
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  //getter method
  bool get isInStock => stock > 0; // retuen boolean 

  String get priceWithVat => (price * 1.07).toStringAsFixed(2); // retuen String

} // end of class Product

class Book extends Product{
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author});

  @override
  String toString() => 'ส่งฟรีทุกกรณี';

} //end of class Book

void main(){
  //กำหนด Object เพื่อเรียกใช้ fields จาก class Product
  final mouse = Product(id: 'P1', name: 'Lenovo', price: 590.00);
  final laptop = Product(id: 'P2', name: 'Asus', price: 32900, stock: 5);

  //แสดงผลข้อมูลประจำ Object
  print(mouse.name);
  print(laptop.price);
  print(mouse.stock);

  //call method toSturing()
  print(mouse); // samae as print(mouse.toString());
  print(laptop.shippingLabel());

  //call getter method
  print(mouse.isInStock);
  print(laptop.priceWithVat);

  //กำหนด Object ของ class Book
  final book = Book(id: 'B1', name: 'เรียน Flutter ง่ายนิดเดียว', price: 450.00, stock: 3, author: 'Natcha');

  print(book.isInStock);

  final cart = <Product>[mouse, laptop, book];
  
  for(final item in cart){
    print('${item.name} -> ${item.shippingLabel()}');
  }

} // end of main