import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 70,left: 10),
            child: Row(
              children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back)),
              SizedBox(width: 15,),
                     Container(
            height:60,
            width: 310,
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
            child: Padding(
              padding: const EdgeInsets.only(top: 8,left: 10,),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search products",
                  suffixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                ),
              ),
            ),
            ),
                TextButton(
                  onPressed: (){
                    Navigator.pop(context);
                  },
                   child: Text("Cancel",style: TextStyle(fontSize: 16,fontWeight: FontWeight.normal,color: Colors.blue),),)
              ],
            ),
          ),
   
        ],
      ),
    );
  }
}