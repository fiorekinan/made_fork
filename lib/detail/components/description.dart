import 'package:flutter/material.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/utils/app_colors.dart';

class Description extends StatelessWidget {
 final ProductsModel product;


 const Description({super.key, required this.product});

@override
 Widget build(BuildContext context) {
   return Padding(
     padding: EdgeInsets.symmetric(vertical: defaultPadding),
     child: Text(
       product.description,
       style: TextStyle(
         height: 1.5,
         color: AppColors.textColor
       ),
     ),
   );
 }
}
