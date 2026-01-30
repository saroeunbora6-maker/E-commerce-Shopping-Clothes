import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/controller/card_controller.dart';
import 'package:project_assignment_app/app/controller/categoryAll_controoler.dart';
import 'package:project_assignment_app/app/controller/category_conttroller.dart';
import 'package:project_assignment_app/app/controller/detail_controller.dart';
import 'package:project_assignment_app/app/controller/products_controller.dart';
import 'package:project_assignment_app/app/screen/cardPage.dart';
import 'package:project_assignment_app/app/screen/detailPage.dart';
import 'package:project_assignment_app/app/screen/searchPage.dart';
import 'package:project_assignment_app/app/screen/seeAll_catecory.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}
int SelectIndex=0;
int count=0;

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
  drawer: Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(
          decoration: BoxDecoration(color: Colors.brown),
          child: Text(
            "Menu",
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text("Home"),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text("Settings"),
          onTap: () {},
        ),
      ],
    ),
  ),
  appBar: AppBar(
    title: const Center(
      child: Text(
        "Products",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
      actions: [
  Stack(
  children: [
    IconButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CartPage()),
        );
      },
      icon: const Icon(Icons.shopping_bag),
    ),

    if (countitem > 0)
      Positioned(
        right: 6,
        top: 6,
        child: CircleAvatar(
          radius: 9,
          backgroundColor: Colors.red,
          child: Text(
            countitem.toString(),
            style: const TextStyle(fontSize: 11, color: Colors.white),
          ),
        ),
      ),
  ],
),


      ],
  ),
  body: Padding(
    padding: const EdgeInsets.only(top: 10,left: 17,right: 17),
    child: SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Fashion Shop",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),),
          Text("Get populaor fashion from home"),
          SizedBox(height: 15,),
          InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Searchpage()));
            },
            child: Container(
            height:60,
            width: 399,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  blurRadius: 5,
                  spreadRadius: 2
                )
              ],
            ),
            child: Row(
              children: [
                SizedBox(width: 10,),
                Text("Search Products",style: TextStyle(fontSize: 16,fontWeight: FontWeight.normal),),
                Spacer(),
                Icon(Icons.search),
                SizedBox(width: 10,),
              ],
            ),
            ),
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Text("Categories",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                Spacer(),
             TextButton(
              onPressed: (){}, 
              child: Text( "See ALL",style: TextStyle(fontSize: 18,fontWeight: FontWeight.normal,color: Colors.red),),),
              SizedBox(width: 20,),
            ],
          ),
             SizedBox(
              height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return 
                        InkWell(
                          onTap: () {
                            setState(() {
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>SeeallCatecory(categoriHome: categories[index].id,categoryJacked: categoriesall[index].id,)));
                            });
                          },
                          child: Container(
                           width: 150,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.white,
                              border: Border.all(
                                width: 1,
                                color: const Color.fromARGB(255, 224, 216, 216),
                              ),
                            ),
                               margin: EdgeInsets.all(10),
                            child: Column(
                              children: [
                                ClipRRect(
                               borderRadius: BorderRadius.circular(15),
                                 child: Container(
                                  width: double.infinity,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                 
                                ),
                                child: Image.asset("${categories[index].image}")
                                    ),
                                   ),
                                   SizedBox(height: 15,),
                                Text("${categories[index].name}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
                              ],
                            ),
                                              
                                            ),
                        );
      
              },
            ),
          ),
          Row(
      
            children: [
              Text("Populor Fashion",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                Spacer(),
             TextButton(
              onPressed: (){}, 
              child: Text( "See ALL",style: TextStyle(fontSize: 18,fontWeight: FontWeight.normal,color: Colors.red),),),
              SizedBox(width: 20,),
            ],
          ),
            
         GridView.builder(
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1 / 1.3,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(top: 8,right: 10),
              child: InkWell(
               onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailpage(
                        productDetail: detail_model[index].id,
                        cartproducts: cartproduc[index].id,
                      ),
                    ),
                  ).then((_) {
                    setState(() {}); 
                  });
                },

                child: Container(
                  decoration: BoxDecoration(
                    borderRadius:BorderRadius.circular(15),
                    color: Colors.white,
                    border: Border.all(width: 1,color: Colors.grey.withOpacity(0.5))
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(15),
                        child: Image.asset(
                    products[index].image,
                    fit: BoxFit.cover,
                    height: 150,
                    width: double.infinity,
                  ),
                      ),
                      
                       Padding(
                         padding: const EdgeInsets.only(top: 15,left: 15),
                         child: Text("${products[index].name}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                       ),
                      
                      Padding(
                        padding: const EdgeInsets.only(top: 5,left: 15),
                        child: Row(
                          children: [
                            Text("${products[index].ratting}"),
                            Icon(Icons.star,color: Colors.amber,),
                             Icon(Icons.star,color: Colors.amber,),
                              Icon(Icons.star,color: Colors.amber,),
                              SizedBox(width: 40,),
                              Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: const Color.fromARGB(255, 243, 130, 167)
                                ),
                                child: Center(child: Text("+",style: TextStyle(fontSize: 21,color: Colors.white),)),
                              ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      
      
        ],
      ),
    ),
  ),
);

  }
  
}