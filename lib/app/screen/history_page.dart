import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/controller/order_controller.dart';

class HistoryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order History")),
      body: orderHistory.isEmpty
          ? Center(child: Text("No order history"))
          : ListView.builder(
              itemCount: orderHistory.length,
              itemBuilder: (context, index) {
                final order = orderHistory[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      "Total: \$${order.totalPrice.toStringAsFixed(2)}",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Date: ${order.orderDate}",
                    ),
                  ),
                );
              },
            ),
    );
  }
}
