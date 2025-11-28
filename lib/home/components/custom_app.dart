import 'package:flutter/material.dart';
import 'package:madefork_app/cart/cart_screen.dart';
import 'package:madefork_app/data/product_data.dart';

class CustomHomeAppBar extends StatelessWidget {
  final VoidCallback? onCartTap;

  const CustomHomeAppBar({super.key, this.onCartTap});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Location",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
            ),
            const SizedBox(height: 3),
            const Text(
              "Jakarta, Indonesia",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 14),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      CartScreen(products: products),
                ),
              );
            },
            child: Icon(
              Icons.shopping_cart,
              size: 26,
              color: Colors.grey.shade600,
            ),
          ),
        ),
      ],
    );
  }
}
