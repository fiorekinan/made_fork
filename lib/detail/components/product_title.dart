import 'package:flutter/material.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/utils/app_colors.dart';




class ProductTitle extends StatelessWidget {
 final ProductsModel product;


 const ProductTitle({super.key, required this.product});


 @override
 Widget build(BuildContext context) {
   final Size size = MediaQuery.of(context).size;


   const double imageWidthRatio = 0.58;
   const double imageHeightRatio = 0.36;
  
   return Padding(
     padding: EdgeInsets.only(
       left: 10,
       bottom: 50
     ),
     child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         Text(
           "Drinkware",
           style: TextStyle(color: AppColors.textColor),
         ),
         SizedBox(height: 5),
         Text(
           product.title,
           style: TextStyle(
             color: AppColors.textColor,
             fontSize: 26,
             fontWeight: FontWeight.bold
           ),
         ),
         Row(
           children: [
             Expanded(
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Text(
                     "Price",
                     style: TextStyle(color: AppColors.textColor),
                   ),
                   Text(
                     product.getFormattedPrice(),
                     style: TextStyle(
                       color: AppColors.textColor,
                       fontSize: 22,
                       fontWeight: FontWeight.bold
                     ),
                   )
                 ],
               ),
             ),
             Hero(
               tag: "${product.id}",
               child: Image.asset(
                 product.images,
                 width: size.width * imageWidthRatio,
                 height: size.height * imageHeightRatio,
                 fit: BoxFit.cover,
               ),
             )
           ],
         )
       ],
     ),
   );
 }
}
