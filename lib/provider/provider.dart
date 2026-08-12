import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:glowroom/model/model.dart';

class Glowroom extends ChangeNotifier{
List<ServiceModel> _services = [];
List<ServiceModel> get service => _services;
final firstore = FirebaseFirestore.instance;

Future<void> addtofirebase(ServiceModel service)async{
  await firstore.collection("glowroom").add(service.tojson()
   
  );

}

Future<void> fetchservices()async{
    final snapshot = await firstore.collection("glowroom").get();
   _services = snapshot.docs.map((doc){
      return ServiceModel.fromjson(doc.data());
    }).toList();
    notifyListeners();
  }
}