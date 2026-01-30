import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/controller/card_controller.dart';
import 'package:project_assignment_app/app/controller/detail_controller.dart';
import 'package:project_assignment_app/app/model/card_model.dart';
class ProductDetailpage extends StatefulWidget {
  final int productDetail;
  final int cartproducts;
  const ProductDetailpage({super.key,required this.productDetail,required this.cartproducts});

  @override
  State<ProductDetailpage> createState() => _ProductDetailpageState();
}
int selectOptionSize=0;
int countitem=0;
class _ProductDetailpageState extends State<ProductDetailpage> {
  @override
  Widget build(BuildContext context) {
  void AddToCart() {
  final Cart_product = cartproduc.firstWhere(
    (item) => item.productId == widget.cartproducts,
  );
  String priceString =Cart_product.sizeOption[selectOptionSize].values.first;
  double price = double.parse(priceString);
  String size=Cart_product.sizeOption[selectOptionSize].keys.first;
  setState(() {
    cartitem.add(
      CartItem(
        id: Cart_product.id,
        productId: Cart_product.productId,
        name: Cart_product.name,
        image: Cart_product.image,
        sizeOption: Cart_product.sizeOption,
        price: price,
        quantity: 1,
        size:size,
      ),
    );
    countitem = cartitem.length;
  });
   ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Added to cart successfully'),backgroundColor: Colors.green,),
      );
}
    final producr_detail=detail_model.firstWhere((item)=>item.productID==widget.productDetail);
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Products"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10,left: 80),
            child: Container(
              height: 200,
              width: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.asset("${producr_detail.image}"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 15,left: 15),
            child: Text("${producr_detail.name}",style: TextStyle(fontSize: 24,fontWeight: FontWeight.normal),),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5,left: 15),
            child: Text("${producr_detail.Des}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.normal),),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10,left: 15),
            child: Row(
              children: [
                Text("${producr_detail.ratting}",style: TextStyle(fontSize: 16,fontWeight: FontWeight.normal),),
                Icon(Icons.star,color: Colors.amber,),
                 Icon(Icons.star,color: Colors.amber,),
                  Icon(Icons.star,color: Colors.amber,),
              ],

            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10,left: 15),
            child: Text("Product Size",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
          ),
          
            Row(
              children: [
                for(int i=0;i<producr_detail.sizeOption.length; i++)
                Padding(
                  padding: const EdgeInsets.only(top: 10,left: 15),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        selectOptionSize=i;
                      });
                    },
                    child: Container(
                      height: 60,
                      width: 70,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1,color: const Color.fromARGB(255, 229, 196, 185)),
                        borderRadius: BorderRadius.circular(15),
                        color:selectOptionSize==i?const Color.fromARGB(255, 231, 177, 157):Colors.white,
                      ),
                     child: Center(child: Text("${producr_detail.sizeOption[i].keys.join(",")}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: selectOptionSize==i?Colors.white:Colors.black),)),
                    ),
                  ),
                ),
              ],
            ),
          SizedBox(height: 270,),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Row(
                spacing: 50,
                children: [
                
                  Column(
                    children: [
                      Text("Price",style: TextStyle(fontSize: 18,fontWeight: FontWeight.normal),),
                      Text("\$${producr_detail.sizeOption[selectOptionSize].values.join(",")}"),

                    ],
                  ),
                  InkWell(
                onTap: () {
                  AddToCart();
                },  
                child: Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.amber,
                  ),
                  child: Center(
                    child: Text(
                      "Add to Card",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

                ],
              ),
            )
        ],
      ),
    );
  }
}