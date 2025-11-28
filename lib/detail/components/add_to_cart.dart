import 'package:flutter/material.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/utils/app_colors.dart';

class AddToCart extends StatelessWidget {
 final ProductsModel product;
 final int quantity;

const AddToCart({
   super.key,
   required this.product,
   required this.quantity,
 });


 @override
 Widget build(BuildContext context) {
   return Padding(
     padding: const EdgeInsets.symmetric(vertical: defaultPadding),
     child: Row(
       children: [
         Container(
           margin: const EdgeInsets.only(right: defaultPadding),
           height: 50,
           width: 54,
           decoration: BoxDecoration(
             borderRadius: BorderRadius.circular(16),
             border: Border.all(),
           ),
           child: IconButton(
             icon: const Icon(Icons.add_shopping_cart_outlined),
            
             onPressed: () {
               ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                   content: Text(
                     "Successfully Added ${product.title}",
                   ),
                   duration: const Duration(seconds: 2),
                 ),
               );
             },
           ),
         ),

         Expanded(
           child: SizedBox(
             height: 50,
             child: ElevatedButton(
               style: ElevatedButton.styleFrom(
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(18),
                 ),
               ),
               onPressed: () {
                 ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(
                     content: Text("${product.title} is purchased"),
                     duration: const Duration(seconds: 2),
                   ),
                 );
               },
               child: const Text(
                 "BUY NOW",
                 style: TextStyle(
                   fontWeight: FontWeight.bold,
                   color: AppColors.textColor,
                 ),
               ),
             ),
           ),
         ),
       ],
     ),
   );
 }
}
