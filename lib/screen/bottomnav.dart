import 'package:flutter/material.dart';
import 'package:glowroom/consonant/appcolous.dart';
import 'package:glowroom/screen/catagory.dart';
import 'package:glowroom/screen/home.dart';
import 'package:glowroom/screen/profile.dart';

class Bottomnav extends StatefulWidget{
  const Bottomnav({super.key});
  @override
  State<Bottomnav>createState() => _Bottomstate();

}
class _Bottomstate extends State<Bottomnav>{
  List page = [
    Home(),
    Catagory(),
    Profile(),

  ];
  int _selectedIndex =0;
@override
  Widget build(BuildContext context){
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            _selectedIndex = value;
          });
          
          
        },
        currentIndex: _selectedIndex,
        selectedItemColor: AppColours.primarycolour,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.category),label: "Category"),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
      ]),
      body: page[_selectedIndex],
    );
  }

}