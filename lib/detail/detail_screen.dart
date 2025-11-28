import 'package:flutter/material.dart';
import 'package:madefork_app/cart/cart_screen.dart';
import 'package:madefork_app/check%20out/widgets/primary_button.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/utils/app_colors.dart';

class DetailScreen extends StatefulWidget {
  final ProductsModel product;
  const DetailScreen({super.key, required this.product});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController rotateController;
  bool isFavorited = false;

  @override
  void initState() {
    super.initState();

    rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    rotateController.dispose();
    super.dispose();
  }

  void toggleFavorite() {
    setState(() {
      isFavorited = !isFavorited;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios_new, size: 20),
                    ),
                    GestureDetector(
                      onTap: toggleFavorite,
                      child: Icon(
                        isFavorited ? Icons.favorite : Icons.favorite_border,
                        color: isFavorited ? AppColors.primary : Colors.black,
                        size: 26,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Center(
                  child: SizedBox(
                    height: 300,
                    width: 300,
                    child: ClipOval(
                      child: AnimatedBuilder(
                        animation: rotateController,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: rotateController.value * 2 * 3.14159,
                            child: child,
                          );
                        },
                        child: Image.asset(
                          widget.product.images,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  "Delivery info",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  "Delivered between monday aug and thursday 20 from 8pm to 9:32 pm",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Return policy",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  "All our foods are double checked before leaving our stores. If you find a broken item, please contact our hotline immediately.",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: PrimaryButton(
                    text: "Add to Cart",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CartScreen(products: [widget.product]),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
