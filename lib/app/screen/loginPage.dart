import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/screen/homePage.dart';
import 'package:project_assignment_app/app/screen/signUpPage.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}
 bool islaoding=false;
class _LoginpageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 69, 161, 236),
     body: SafeArea(
    child: Column(
      children: [
        SizedBox(height: 20,),
      Text("Welcon to LoginPage",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),

      SizedBox(height: 160,),
      Center(
        child: Container(
          height: 340,
          width: 370,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                blurRadius: 5,
                spreadRadius: 5,
              )
            ],
          ),
          child: Column(
              children: [
                SizedBox(height: 15,),
                Text("Login Page",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                SizedBox(height: 60,),
                Container(
                  height: 60,
                  width: 360,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        blurRadius: 5,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: TextField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: "pleas input Email",
                      labelText: "Email",
                      prefixIcon: const Icon(Icons.email),
                      border: InputBorder.none
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                   height: 60,
                  width: 360,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        blurRadius: 5,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: TextField(
                    obscureText: true, 
                    decoration: InputDecoration(
                      hintText: "pleas input password",
                      labelText: "Password",
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: const Icon(Icons.visibility), 
                      border: InputBorder.none
                    ),
                  ),
                ),
               
                 Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                    Text("Do you want to SignUp",style: TextStyle(fontSize: 15,fontWeight: FontWeight.normal),),
                     TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Signuppage()));
                      },
                       child: Text("SignUp")),
                   ],
                 ),
                
                Padding(
                  padding: const EdgeInsets.only(top: 1,left: 110,),
                  child: Text("ForgetPassword",style: TextStyle(color: Colors.blue),),
                )
              ],
)
        ),
      ),
      SizedBox(height: 50,),
      InkWell(
  onTap: islaoding ? null : () async {
    setState(() {
      islaoding = true; 
    });
    await Future.delayed(const Duration(seconds: 2));

    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Homepage()),
      );
    }
    setState(() {
    islaoding = false;
    });
  },
  child: Container(
    height: 60,
    width: 350,
    decoration: BoxDecoration(
      color: Colors.brown,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Center(
      child: islaoding
          ? const CircularProgressIndicator(color: Colors.white)
          : const Text(
              "Login",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
    ),
  ),
)
      ],
    )
    ),
    );
  }
}