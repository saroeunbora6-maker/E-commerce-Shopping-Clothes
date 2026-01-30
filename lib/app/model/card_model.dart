
class CartItem {
  final int id;
  final int productId;
  final String name;
  final String image;
  final List<Map<String,dynamic>>sizeOption;
  int quantity;
  final double price;
  final String size;
  

  CartItem({
    required this.id,
    required this.productId,
    required this.name,
    required this.image,
    required this.sizeOption,
    this.quantity = 1,
    required this.price,
    required this.size,
  });
}
