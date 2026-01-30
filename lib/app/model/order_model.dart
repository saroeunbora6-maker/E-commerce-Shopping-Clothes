import 'package:project_assignment_app/app/model/card_model.dart';

class OrderModel {
  final List<CartItem> items;
  final double totalPrice;
  final DateTime orderDate;

  OrderModel({
    required this.items,
    required this.totalPrice,
    required this.orderDate,
  });
}
