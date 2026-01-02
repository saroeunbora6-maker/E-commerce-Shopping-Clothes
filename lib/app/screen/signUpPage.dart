import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/screen/homePage.dart';
import 'package:project_assignment_app/app/screen/loginPage.dart';
import 'package:project_assignment_app/app/screen/signUpPage.dart';

class Signuppage extends StatefulWidget {
  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _LoginpageState();
}
 bool islaoding=false;
class _LoginpageState extends State<Signuppage> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController email_conroller=TextEditingController();
    final TextEditingController password_controller=TextEditingController();
    final TextEditingController confirm_controller=TextEditingController();
  void SignUppgae(
  BuildContext context,
  String email,
  String password,
  String confirm,
) {
  if (email.isEmpty || password.isEmpty || confirm.isEmpty) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Error"),
          content: Text("Please fill all fields"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
    return;
  }

  if (password != confirm) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Error"),
          content: Text("Password does not match"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
    return;
  }

  print("Sign Up Successful");
}

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 69, 161, 236),
     body: SafeArea(
    child: Column(
      children: [
        SizedBox(height: 20,),
      Text("Welcon to SignUpPage",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),

      SizedBox(height: 160,),
      Center(
        child: Container(
          height: 390,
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
                SizedBox(height: 40,),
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
                      hintText: "Confirm password",
                      labelText: "Confirmpassword",
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: const Icon(Icons.visibility), 
                      border: InputBorder.none
                    ),
                  ),
                ),
                       TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginpage()));
                      },
                       child: Padding(
                         padding: const EdgeInsets.only(top: 8,left: 190),
                         child: Text("Login"),
                       )),
                Padding(
                  padding: const EdgeInsets.only(top: 1,left: 200,),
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
      child: Text("Create Account",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),
    ),
    // child: Center(
    //   child: islaoding
    //       ? const CircularProgressIndicator(color: Colors.white)
    //       : const Text(
    //           "Login",
    //           style: TextStyle(
    //             fontSize: 25,
    //             fontWeight: FontWeight.bold,
    //             color: Colors.white,
    //           ),
    //         ),
    // ),
  ),
)
      ],
    )
    ),
    );
  }
}