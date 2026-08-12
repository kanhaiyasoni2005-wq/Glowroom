import 'package:flutter/material.dart';
import 'package:glowroom/widget/custom_catagory.dart';

class Catagory extends StatelessWidget{
  const Catagory({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Padding(padding: EdgeInsets.all(8.0),
      child: GridView(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200,
        mainAxisExtent: 200,
      // childAspectRatio: 3/2,
      ),
      children: [
        CustomCatagory(icon: "assets/images/1.svg", servicename: "Massage",height: 150,width: 200,h1: 60,w1: 60,text: 100,),
        CustomCatagory(icon: "assets/images/2.svg", servicename: "Haircut",height: 150,width: 200,h1: 60,w1: 60,text: 100,),
        CustomCatagory(icon: "assets/images/3.svg", servicename: "Facial",height: 150,width: 200,h1: 60,w1: 60,text: 100,),
        CustomCatagory(icon: "assets/images/4.svg", servicename: "Manicure",height: 150,width: 200,h1: 60,w1: 60,text: 100,),
        CustomCatagory(icon: "assets/images/5.svg", servicename: "Pedicure",height: 150,width: 200,h1: 60,w1: 60,text: 100,),
        CustomCatagory(icon: "assets/images/6.svg", servicename: "Makeup",height: 150,width: 200,h1: 60,w1: 60,text: 100,),
        CustomCatagory(icon: "assets/images/7.svg", servicename: "Spa",height: 150,width: 200,h1: 60,w1: 60,text: 100,),
        CustomCatagory(icon: "assets/images/8.svg", servicename: "Nails",height: 150,width: 200,h1: 60,w1: 60,text: 100,),
      ],
      )
      ),
    );
  }
}