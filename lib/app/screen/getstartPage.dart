import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/screen/homePage.dart';
import 'package:project_assignment_app/app/screen/loginPage.dart';

class Getstartpage extends StatefulWidget {
  const Getstartpage({super.key});

  @override
  State<Getstartpage> createState() => _GetstartpageState();
}
bool isBtnLoading = false;

class _GetstartpageState extends State<Getstartpage> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "asset/60f0d2c652362002e50df2a4f5c4029f.jpg",
      "title": "Manage your tasks",
      "desc": "Manage your tasks efficiently with Core Structure",
    },
    {
      "image": "asset/bbbf84d56da79407_800x800ar.png",
      "title": "Track progress",
      "desc": "Track your daily work and progress easily",
    },
    {
      "image": "asset/fashion-clothing-store-for-women-template-hand-drawn-cartoon-flat-illustration-with-shopping-buying-products-cloth-or-dresses-design-vector.jpg",
      "title": "Achieve goals",
      "desc": "Achieve your goals faster and smarter",
    },
     {
      "image": "asset/customers-buying-clothes-second-hand-retail-shop_778687-1320.avif",
      "title": "Achieve goals",
      "desc": "Achieve your goals faster and smarter",
    },
  ];

  @override
  Widget build(BuildContext context) {
    bool isLastPage = currentIndex == pages.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                   isBtnLoading?CircularProgressIndicator(): Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginpage()));
                  },
                  child: const Text("Skip"),
                ),
              ),
                SizedBox(height: 40,),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() => currentIndex = index);
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                       Container(
                        height: 300,
                        width: 300,
                        child: Image.asset(pages[index]["image"]!,fit: BoxFit.fill,),
                       ),
                       SizedBox(height: 15,),
                       Text(pages[index]["title"]!,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                       SizedBox(height: 10,),
                       Text(pages[index]["desc"]!,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      pages.length,
                      (index) => _dot(isActive: index == currentIndex),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                    ),
                    onPressed: isBtnLoading ? null : () async {
                  if (isLastPage) {
                    setState(() {
                      isBtnLoading = true;
                    });
                    await Future.delayed(const Duration(seconds: 2));
                    if (mounted) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => Loginpage()),
                      );
                    }
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: isBtnLoading 
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.blue,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        isLastPage ? "Continue" : "Next",
                        style: const TextStyle(color: Colors.white),
                      ),
                                    
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

  Widget _dot({required bool isActive}) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      width: isActive ? 18 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.black : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
