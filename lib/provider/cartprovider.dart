import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:glowroom/model/model.dart';

class Cartprovider extends ChangeNotifier{
  List<ServiceModel> _cartItems= [];
  List<ServiceModel> get getitem => _cartItems;
  final firestore = FirebaseFirestore.instance;
  Future<void> addtocart(ServiceModel service)async{
    await firestore.collection("spaCart").add(service.tojson());
    
  }
  Future<void> fetchcart()async{
    final snapshot = await firestore.collection("spaCart").get();
    _cartItems = snapshot.docs.map((doc){
      return ServiceModel.fromjson(doc.data(),);
    }).toList();
    notifyListeners();
  }
  
}