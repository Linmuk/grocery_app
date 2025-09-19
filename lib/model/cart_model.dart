import 'package:flutter/cupertino.dart';

class CartModel extends ChangeNotifier{
  //list of items in the cart
  final List _shopItems = [
    // [itemName, itemPrice, imagePath, color]
    ["Apples", "50.00", "assets/images/aple.jpg", const Color(0xFFFE6D73)],
    ["Bananas", "20.00", "assets/images/banana.jpg", const Color(0xFFF9C80E)],
    ["Grapes", "100.00", "assets/images/grapes.jpg", const Color(0xFFA3CEF1)],
    ["Mangoes", "60.00", "assets/images/mango.jpg", const Color(0xFFF596AA)],
  //   ["Oranges", "90.00", "assets/images/orange.jpg", const Color(0xFFF6A609)],
  //   ["Pineapples", "200.00", "assets/images/pineapple.png", const Color(0xFF4AC8EA)],
  //   ["Strawberries", "450.00", "assets/images/strawberry.png", const Color(0xFFEE6C4D)],
  //   ["Watermelons", "300.00", "assets/images/watermelon.png", const Color(0xFF9BC53D)],
   ];

  


  //list of items in the cart
   List _cartItems = [];
//get items in the shop
   get shopItems => _shopItems;

   get cartItems => _cartItems;

  //add items to the cart
   void addItemToCart(int index){
     _cartItems.add(_shopItems[index]);
     notifyListeners();
   }

   //remove items from the cart
   void removeItemFromCart(int index){
     _cartItems.removeAt(index);
     notifyListeners();
   }
   //calculate total price
    String calculateTotal(){
     double total = 0.0;
     for(int i = 0; i < _cartItems.length; i++){
      total += double.parse(_cartItems[i][1]);
     }
     return total.toStringAsFixed(2);
   }
}