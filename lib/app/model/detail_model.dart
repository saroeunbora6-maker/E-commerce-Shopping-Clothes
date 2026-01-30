class DetailModel {
   final int id;
   final int productID;
  final String name;
  final String image;
  final String Des;
  final double ratting;
  final List<Map<String,dynamic>>sizeOption;

  DetailModel({required this.id, required this.productID, required this.name, required this.image, required this.Des, required this.ratting, required this.sizeOption});
}