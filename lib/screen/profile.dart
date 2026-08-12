import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:glowroom/consonant/apptext.dart';
import 'package:glowroom/screen/icons.dart';
import 'package:glowroom/widget/custom_catagory.dart';

class Profile extends StatelessWidget{
  const Profile({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile",style: Apptext.semibold,),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FaIcon(FontAwesomeIcons.gear),
          )
        ],
      ),
      body: Padding(padding: EdgeInsets.all(10),
      child: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
          ClipOval(
            
            child: Icon(Icons.person, size: 100, color: Colors.grey,)),
              SizedBox(height: 20,),
              Text("User Name", style: Apptext.bold),
              SizedBox(height: 10,),
              Text("User@gmail.com",style: Apptext.ragular,),
              SizedBox(height: 20,),
                ],
              ),
              
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomCatagory(icon: AppIcons.dress, servicename: "Dress"),
                  SizedBox(width: 10,),
                  CustomCatagory(icon: AppIcons.agarbatti, servicename: "Agarbatti"),
                  SizedBox(width: 10,),
                  CustomCatagory(icon: AppIcons.perfuem, servicename: "Perfuem"),
                  SizedBox(width: 10,),
                
                  
                
                ],),
          
                SizedBox(height: 10,),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),  
                  child: SizedBox(
                    // height: double.infinity,
                    // width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left:20),
                          child: Text("Order history",style: Apptext.semibold,),
                        ),
                        ListTile(
                          leading: FaIcon(FontAwesomeIcons.clockRotateLeft),
                          title: Text("Service history",style: Apptext.ragular,),
                          trailing: FaIcon(FontAwesomeIcons.arrowRight),
                    
                        ),
                         
                       
                    
                      ],
                    
                    ),
                  ),
                  
                ),
                 Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),  
                  child: SizedBox(
                    // height: double.infinity,
                    // width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       
                         SizedBox(height: 10,),
                        Padding(
                          padding: const EdgeInsets.only(left:20),
                          child: Text("Saved Addresses",style: Apptext.semibold,),
                        ),
                         ListTile(
                          leading: FaIcon(FontAwesomeIcons.clockRotateLeft),
                          title: Text("Saved Address",style: Apptext.ragular,),
                          trailing: FaIcon(FontAwesomeIcons.arrowRight),
                    
                        ),
                       
                       
                    
                      ],
                    
                    ),
                  ),
                  
                ),
                 Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),  
                  child: SizedBox(
                    // height: double.infinity,
                    // width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       
                    
                        SizedBox(height: 10,),
                        ListTile(
                          leading: FaIcon(FontAwesomeIcons.clockRotateLeft),
                          title: Text("Settings",style: Apptext.ragular,),
                          trailing: FaIcon(FontAwesomeIcons.arrowRight),
                        ),
                       
                    
                      ],
                    
                    ),
                  ),
                  
                )
                
          
                
                
                ],
              ),
        ),
          
        
      ),
      )
    );
  }

}