import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:glowroom/consonant/apptext.dart';
import 'package:glowroom/model/model.dart';
import 'package:glowroom/provider/cartprovider.dart';
import 'package:glowroom/screen/icons.dart';
import 'package:provider/provider.dart';

class Serviceoverview extends StatelessWidget{
  final ServiceModel service;
  const Serviceoverview({required this.service,super.key});
  @override
  Widget build (BuildContext context){
    return  Scaffold(
      
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(service.image, height: 450, width: double.infinity,
            fit: BoxFit.cover,),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(service.name, style: Apptext.bold,

                ),
                FaIcon(AppIcons.heart, color: Colors.grey,),
               
                
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, ),
            child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10,),
                  Text(service.desc, style: Apptext.ragular,),
                   SizedBox(height: 10,),
                  Text(service.price.toString(), style: Apptext.bold.copyWith(color: Colors.green),),
            
              ],
            ),
          ),
           
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: 50,
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Quty"),
                    ElevatedButton(onPressed: (){
                      final data = ServiceModel(desc: service.desc, image: service.image  , name: service.name, price: service.price);
                      context.read<Cartprovider>().addtocart(data);

                    }, child: Text("Add to cart")),
                  ],
                ),
              ),
            ),
          )

          

        ],
      ),

    );
  }
}