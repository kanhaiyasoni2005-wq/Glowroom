import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glowroom/screen/_service.dart';


class CustomCatagory extends StatelessWidget{
  
  final String icon;
  final String servicename;
  final double height;
  final double width;
  final double h1;
  final double w1;
  final double text;
  
  const CustomCatagory({required this.icon,required this.servicename, super.key, this.height=50, this.width=65, this.h1=40, this.w1=40, this.text=60});
@override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return Servicepage(catagory: servicename,);
            }));
          },
          child: Card(              
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                       
                           child:  SizedBox(
                              height: height,
                              width: width,
                              child: ClipRRect(                  
                                borderRadius: BorderRadius.circular(1),
                                child: Center(
                                  child: SvgPicture.asset(icon,
                                  height: h1,
                                  width: w1,
                                  fit: BoxFit.contain,
                                  ),
                                )  
                              ),
                            ),
                       
                         
                      ),
        ),
                    SizedBox(height: 5,),
                    SizedBox(
                      width: text,
                      child: Text(servicename,softWrap: true,
                      
                    ),)
      ],
    );
  }
}