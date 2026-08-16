import 'package:flutter/material.dart';

import 'package:glowroom/consonant/appcolous.dart';
import 'package:glowroom/consonant/apptext.dart';
import 'package:glowroom/screen/cart_screen.dart';

import 'package:glowroom/screen/icons.dart';

import 'package:glowroom/widget/custom_catagory.dart';
import 'package:glowroom/widget/service.dart';


class Home extends StatelessWidget{
  Home({super.key});
  
final List<Map<String, dynamic>> page = [
  {
    "image": "assets/images/a.jpg",
    "name": "massage thi",
    "desc": "light massage",
    "price": 199.99,
  },
  {
    "image": "assets/images/b.jpg",
    "name": "massage thi",
    "desc": "light massage",
    "price": 349.50,
  },
  {
    "image": "assets/images/c.jpg",
    "name": "massage thi",
    "desc": "light massage",
    "price": 149.75,
  },
  {
    "image": "assets/images/d.jpg",
    "name": "massage thi",
    "desc": "light massage",
    "price": 499.00,
  },
  {
    "image": "assets/images/e.jpg",
    "name": "massage thi",
    "desc": "light massage",
    "price": 279.25,
  },
  {
    "image": "assets/images/f.jpg",
    "name": "massage thi",
    "desc": "light massage",
    "price": 399.99,
  },
  {
    "image": "assets/images/h.jpg",
    "name": "massage thi",
    "desc": "light massage",
    "price": 599.50,
  },


  ] ;
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Icon(Icons.notifications),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: IconButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen()));
            }, icon: Icon(Icons.shopping_cart)),
          ),
        ],
        centerTitle: false,
        title: Text("Home",style: Apptext.bold,),
        
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(padding: EdgeInsets.symmetric(horizontal: 15),
            child:  Card(
              color: AppColours.white,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.search_rounded),
                  ),
                  Text("search..",style: Apptext.light,)
                ],
              ),
            ),),
            SizedBox(height: 10,),
        
        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              
                child:  AspectRatio(
                  aspectRatio: 16/9,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                          
                    child: Image.asset("assets/images/spa.png",
                    fit: BoxFit.cover
                    ),
                  ),
                ),
                
              
            ),
            SizedBox(height: 5,),
           SingleChildScrollView(
            scrollDirection: Axis.horizontal,
             child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 15),
               child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomCatagory(icon: AppIcons.agarbatti, servicename: "hair masage",),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: CustomCatagory(icon: AppIcons.facial, servicename: "facial",),
                  ),
                  CustomCatagory(icon: AppIcons.spaicon, servicename: "full body massage",),
                  CustomCatagory(icon: AppIcons.dress,servicename: "professional",),
                  CustomCatagory(icon: AppIcons.spa, servicename: "other service",),
                ],
               ),
              
             ),
           ),
           SizedBox(height: 10,),
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 10),
             child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Best Sellers", style: Apptext.semibold,),
                Text("see All", style: TextStyle(color: Colors.green, fontWeight: FontWeight.w400))
              ],
             ),
           ),
           SizedBox(height: 10,),
           SizedBox(
            height: 200,
             child: ListView.builder(
              scrollDirection: Axis.horizontal,
              
              itemCount: page.length,
              itemBuilder: (context,index){
                
                
                final item = page[index];
                // ServiceModel service = ServiceModel.fromjson(item);
                return Service(desc: item["desc"], image: item["image"], name: item["name"], price: item["price"].toString(),);
              }
              
              ),
           ),
        
           
        
        
        
        
        
          ],
        
        
        ),
      ),
    

    );
  }
}