import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/controller/card_controller.dart';
import 'package:project_assignment_app/app/screen/checkOut_page.dart';


class CartPage extends StatefulWidget {
const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
@override
Widget build(BuildContext context) {

  void deleteProduct(int productID) {
  setState(() {
    cartitem.removeWhere((item) => item.id ==  productID);
  });
}
  double getTotalPrice() {
  double total = 0;
  for (var item in cartitem) {
    total += item.price * item.quantity;
  }
  return total;
}

  return Scaffold(
  appBar: AppBar(title: const Text('Shopping Cart')),
      body: cartitem.isEmpty
      ? const Center(child: Text('Cart is empty'))
      : ListView.builder(
      itemCount: cartitem.length,
      itemBuilder: (context, index) {
      final item = cartitem[index];
      return 
          Padding(
            padding: const EdgeInsets.all(6),
            child: Container(
              height: 100,
              width: 400,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    blurRadius: 4
                  )
                ],
              ),
              child: Row(
                children: [
                  Container(
                    height: double.infinity,
                    width: 100,
                    child: Image.asset(item.image),
                  ),
                  SizedBox(width: 20,), 
                      Container(
                        height: double.infinity,
                        width: 225,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("${item.name}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                            Text("Size : ${item.size}",style: TextStyle(fontWeight: FontWeight.normal,fontSize: 20),),
                              Text("Price :\$${item.price.toStringAsFixed(2)}",style: TextStyle(fontWeight: FontWeight.normal,fontSize: 20)),
                          ],
                        ),
                        
                      ),
                      IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Delete Product"),
                          content: Text("Do you want to delete this product?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context); 
                              },
                              child: Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () {
                                deleteProduct(item.id);
                                Navigator.pop(context); 
                              },
                              child: Text(
                                "Delete",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                )

                ],
              )
            ),
          );

      },
      ),
bottomNavigationBar: SafeArea(
  child: Container(
    height: 70,
    padding: EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 8,
          offset: Offset(0, -2),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
        "Total: \$${getTotalPrice().toStringAsFixed(2)}",
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green, 
            foregroundColor: Colors.black, 
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckoutPage()));
          },
          child: Text("Checkout"),
        ),

      ],
    ),
  ),
),

);
}
}