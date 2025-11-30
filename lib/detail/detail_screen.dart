import 'package:flutter/material.dart';
import 'package:madefork_app/cart/cart_screen.dart';
import 'package:madefork_app/check out/widgets/primary_button.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/utils/app_colors.dart';

String formatPrice(int price) {
  return "Rp ${price.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => "${m[1]}.")}";
}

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
      duration: Duration(seconds: 20),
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
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back_ios_new, size: 20),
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

                SizedBox(height: 20),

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

                SizedBox(height: 26),

                Center(
                  child: Text(
                    widget.product.title,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 6),

                Center(
                  child: Text(
                    formatPrice(widget.product.price),
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                SizedBox(height: 35),

                Text(
                  "Delivery info",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                SizedBox(height: 4),
                Text(
                  "Delivered between monday aug and thursday 20 from 8pm to 9:32 pm",
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),

                SizedBox(height: 20),

                Text(
                  "Return policy",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                SizedBox(height: 4),
                Text(
                  "All our foods are double checked before leaving our stores. If you find a broken item, please contact our hotline immediately.",
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),

                Spacer(),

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
               SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
