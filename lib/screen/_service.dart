import 'package:flutter/material.dart';

import 'package:glowroom/provider/provider.dart';
import 'package:glowroom/screen/service_overview.dart';
import 'package:provider/provider.dart';


class Servicepage extends StatefulWidget{
  final String catagory;

  const Servicepage({required this.catagory, super.key});
  @override
  State<Servicepage> createState() => _ServiceState();

  
 }
 class _ServiceState extends State<Servicepage>{
  @override
  void initState() {

    super.initState();
    context.read<Glowroom>().fetchservices(
      // widget.catagory
    );
    // addService();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Consumer<Glowroom>(builder: (context, spa, child){
        return GridView.builder(
          
          itemCount: spa.service.length,
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200,
        childAspectRatio: 3/3), itemBuilder: (context, index){
          final service = spa.service[index];

          return InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return Serviceoverview(service:   service,);
              }));
              // Handle tap event if needed
            },
            child: Card(
            
                
                child: Column(
                  children: [
                    Image.asset(service.image, height: 100, width: 100,
                    fit :  BoxFit.cover),
                    Text(service.name, softWrap: true,),
                    Text(service.desc, softWrap: true,),
                    Text("\$${(service.price).toStringAsFixed(2)}"),
                  ],
                
              ),
            ),
          );
        });
      }),

    );
  }

 }