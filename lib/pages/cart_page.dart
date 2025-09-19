import 'package:flutter/material.dart';
import 'package:grocery_app/model/cart_model.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget{
  const CartPage({super.key});

 @override
 Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(title: Text("My Cart") ),
    body: Consumer<CartModel>(
      builder: (context, value, child){
        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: value.cartItems.length,
                padding: const EdgeInsets.all(12),
                itemBuilder: (context, index){
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300, width: 2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                    leading: Image.asset(value.cartItems[index][2], height: 36,),
                    title: Text(value.cartItems[index][0]),
                    subtitle: Text("KSh ${value.cartItems[index][1]}"),
                    trailing: IconButton(
                      icon: Icon(Icons.remove_circle),
                      onPressed: (){
                        Provider.of<CartModel>(context, listen: false).removeItemFromCart(index);
                      },
                    ),
                    ),

                  );
                }
              ),
            ),
            Padding(
              padding:const EdgeInsets.all(36.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Total Price", style: TextStyle(color: Colors.white),),
                        Text(value.calculateTotal(), style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),),
                      ],
                    )
                  ], 
              ),
              ),
            ),
          ],
        );
      },
    ),
   );
 }
}