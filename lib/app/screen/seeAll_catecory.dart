import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/controller/categoryAll_controoler.dart';
import 'package:project_assignment_app/app/controller/categoryDetail_Controller.dart';
import 'package:project_assignment_app/app/screen/category_detail.dart';
class SeeallCatecory extends StatefulWidget {
  final int categoriHome;
  final int categoryJacked;
  const SeeallCatecory({super.key,required this.categoriHome,required this.categoryJacked});

  @override
  State<SeeallCatecory> createState() => _SeeallCatecoryState();
}

class _SeeallCatecoryState extends State<SeeallCatecory> {
  @override
  Widget build(BuildContext context) {
    final category=categoriesall.firstWhere((item)=>item.productID==widget.categoriHome);
    final category_jacked=categoriesall.firstWhere((item)=>item.productID==widget.categoryJacked);
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("All Categort")),
      ),
      body: 
       SingleChildScrollView(
        scrollDirection: Axis.vertical,
         child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8,left: 50),
                child: Container(
                  height: 200,
                  width: 350,
                  child: Image.asset(category.image)
                ),
              ),
              SizedBox(height: 15,),
              Text("All product Jacked",style: TextStyle(fontSize: 25),),
                 GridView.builder(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1 / 1.3,
            ),
            itemCount: category_jacked.categor1.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoryDetail(categoryDetail: categoryDetail_controller[index].id)));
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
                      category_jacked.categor1[index].image,
                      fit: BoxFit.cover,
                      height: 150,
                      width: double.infinity,
                    ),
                        ),
                        
                         Padding(
                           padding: const EdgeInsets.only(top: 15,left: 15),
                           child: Text("${category_jacked.categor1[index].name}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                         ),
                        
                        Padding(
                          padding: const EdgeInsets.only(top: 5,left: 15),
                          child: Row(
                            children: [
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
      
    );
  }
}