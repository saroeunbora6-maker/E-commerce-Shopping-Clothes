import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/controller/categoryDetail_Controller.dart';

class CategoryDetail extends StatefulWidget {
 final int categoryDetail;
  const CategoryDetail({super.key ,required this.categoryDetail});

  @override
  State<CategoryDetail> createState() => _CategoryDetailState();
}
class _CategoryDetailState extends State<CategoryDetail> {
  @override
  Widget build(BuildContext context) {
    final category_detail=categoryDetail_controller.firstWhere((element) => element.productID==widget.categoryDetail);
    
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Category"),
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
              child: Image.asset("${category_detail.categor2.first.image}"),
            ),
          ),
          
          
        ],
      ),
    );
  }
}