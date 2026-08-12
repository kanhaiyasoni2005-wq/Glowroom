import 'package:flutter/material.dart';
import 'package:glowroom/screen/_service.dart';


class Service extends StatelessWidget{
  final String name;
  final String desc;
  final String price;
  final String image;

  const Service({ required this.desc,required this.image, required this.name, required this .price, super.key});

  @override
  Widget build(BuildContext context){
    return Padding(padding: EdgeInsets.all(10),
    child: InkWell(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return Servicepage(catagory: name,);
        }));
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(5),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.asset(image,fit: BoxFit.cover, height: 70,width: 90,),
              
              ),
            ),
            SizedBox(height: 5,),
            SizedBox(
              width: 90,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name),
                  Text(desc),
      
                  Text(price, style: TextStyle(color: Colors.green),),
                ],
              ),
              
            )
      
      
      
          ],
        ),
      ),
    ),);
  }
}