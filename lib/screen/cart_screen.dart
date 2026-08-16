import 'package:flutter/material.dart';
import 'package:glowroom/provider/cartprovider.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget{
  const CartScreen({super.key});
  @override
  State<CartScreen> createState()=> CartState();

  
}
class CartState extends State<CartScreen>{
  @override
  void initState() {
   
      super.initState();
      context.read<Cartprovider>().fetchcart();
  }
@override
Widget build(BuildContext context){
  final data = context.watch<Cartprovider>().getitem;
  return Scaffold(

    appBar: AppBar(
      title: Text("Your Cart"),
    ),
    body: Column(
      children: [
        Expanded(
          child: Padding(padding: EdgeInsets.all(8),
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder:(context, index){
            final item = data[index];
            return Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
              ),
              child: ListTile(
                leading: Image.asset(item.image),
                title: Text(item.name),
                subtitle: Text(item.desc),
                trailing: Text(item.price.toString(),style: TextStyle(color: Colors.green),),
          
              ),
            );
          }) ,),
        ),

        // Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total"),
              SizedBox(
                
                width:200,
                child:  ElevatedButton(onPressed: (){}, child: Text("Buy")))
            ],
          ),
        )
      ],
    ),
    

  );
}
}
