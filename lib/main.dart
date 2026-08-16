import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:glowroom/consonant/appthem.dart';
import 'package:glowroom/firebase_options.dart';
import 'package:glowroom/provider/cartprovider.dart';
import 'package:glowroom/provider/provider.dart';
import 'package:glowroom/screen/bottomnav.dart';
import 'package:provider/provider.dart';



void main() async{
WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
  
 );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=>Glowroom()),
        ChangeNotifierProvider(create: (_)=>Cartprovider()),
      ],
      child:
    const MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: Appthem.lightTheme,
      home: Bottomnav(),
    );
  }
}

