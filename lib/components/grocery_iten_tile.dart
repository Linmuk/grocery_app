// import 'package:flutter/material.dart';

// class GroceryItenTile extends StatelessWidget{
//   final String itemName;
//   final String itemPrice;
//   final String imagePath;
//   final dynamic color;

//   const GroceryItenTile(
//     {
//     super.key,
//     required this.itemName,
//     required this.itemPrice,
//     required this.imagePath,
//     required this.color,
//     }
//     );

//   @override
//   Widget build(BuildContext context) {
//     return Container();
//   }
// }

import 'package:flutter/material.dart';

class GroceryItenTile extends StatelessWidget {
  final String itemName;
  final String itemPrice;
  final String imagePath;
  final dynamic color;
  void Function()? onPressed;

  GroceryItenTile({
    super.key,
    required this.itemName,
    required this.itemPrice,
    required this.imagePath,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Image with error handling
            Container(
              height: 100,
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 100,
                    width: 100,
                    color: Colors.grey[300],
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.grey[600],
                      size: 40,
                    ),
                  );
                },
              ),
            ),
            
            // Item name
            Text(
              itemName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            // Price and add button
            MaterialButton(
              onPressed: () {
                // Add to cart functionality
              },
              color: color,
              child: Text(
                'KSh ${itemPrice}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}