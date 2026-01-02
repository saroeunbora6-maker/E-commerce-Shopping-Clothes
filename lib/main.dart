import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/screen/getstartPage.dart';

void main(List<String> args) {
  runApp(Myapp());
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Getstartpage(),
    );
  }
}