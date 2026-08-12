import 'package:flutter/material.dart';

class CatagoryOverview extends StatelessWidget {
  final String name;

   const CatagoryOverview({super.key, required this.name});

   @override
   Widget build(BuildContext context) {

     return Scaffold(
      body: Center(
        child: Text(name,style: TextStyle(fontSize: 30),),
      )
      
       
     );
   }
 }