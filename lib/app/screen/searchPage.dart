import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/controller/categoryDetail_Controller.dart';
import 'package:project_assignment_app/app/controller/products_controller.dart';
import 'package:project_assignment_app/app/model/categorydetail_modelTwo.dart';
import 'package:project_assignment_app/app/model/product_model.dart';
class Searchpage extends StatefulWidget {
  const Searchpage({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  TextEditingController searchController = TextEditingController();

  List<ProductModel> filteredProducts = [];
  List<CategorydetailModeltwo> filteredCategory = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = products;
    filteredCategory = _getAllCategoryItems();
  }

  List<CategorydetailModeltwo> _getAllCategoryItems() {
    List<CategorydetailModeltwo> list = [];
    for (var cat in categoryDetail_controller) {
      list.addAll(cat.categor2);
    }
    return list;
  }

  void _search(String keyword) {
    setState(() {
      filteredProducts = products
          .where((p) =>
              p.name.toLowerCase().contains(keyword.toLowerCase()))
          .toList();

      filteredCategory = _getAllCategoryItems()
          .where((c) =>
              c.name.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /// 🔍 Search Bar
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: 4,
                          )
                        ],
                      ),
                      child: TextField(
                        controller: searchController,
                        onChanged: _search,
                        decoration: const InputDecoration(
                          hintText: "Search products",
                          border: InputBorder.none,
                          suffixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      searchController.clear();
                      _search("");
                    },
                    child: const Text("Cancel"),
                  )
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  if (filteredProducts.isNotEmpty) ...[
                    const Padding(
                      padding: EdgeInsets.all(8),
                      child: Text("Products",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    ...filteredProducts.map(
                      (p) => ListTile(
                        leading: Image.asset(p.image, width: 40),
                        title: Text(p.name),
                        subtitle: Text("Rating: ${p.ratting}"),
                      ),
                    ),
                  ],

                  if (filteredCategory.isNotEmpty) ...[
                    const Padding(
                      padding: EdgeInsets.all(8),
                      child: Text("Category",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    ...filteredCategory.map(
                      (c) => ListTile(
                        leading: Image.asset(c.image, width: 40),
                        title: Text(c.name),
                        subtitle: Text("Rating: ${c.ratting}"),
                      ),
                    ),
                  ],

                  if (filteredProducts.isEmpty &&
                      filteredCategory.isEmpty)
                    const Center(child: Text("No result found")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
