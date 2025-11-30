import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:madefork_app/cart/components/cart_item.dart';
import 'package:madefork_app/check out/widgets/primary_button.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/utils/app_colors.dart';
import 'package:madefork_app/wishlist/components/wishlist_service.dart';
import 'package:intl/intl.dart';

class CartScreen extends StatefulWidget {
  final List<ProductsModel> products;

  const CartScreen({super.key, required this.products});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final Map<int, int> quantities = {};

  @override
  void initState() {
    super.initState();
    for (var p in widget.products) {
      quantities[p.id] = 1;
    }
  }

  // HITUNG TOTAL CART
  int getTotalPrice() {
    int sum = 0;
    for (var p in widget.products) {
      sum += p.price * quantities[p.id]!;
    }
    return sum;
  }

  String formatPrice(int price) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(price);
  }

  @override
  Widget build(BuildContext context) {
    final bool isEmpty = widget.products.isEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F8),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/main');
          },
        ),
        title: const Text(
          "Cart",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),

      body: isEmpty ? _buildEmptyView(context) : _buildCartView(),
    );
  }

  Widget _buildEmptyView(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  color: AppColors.textColor.withValues(alpha: .5),
                  size: 100,
                ),

                const SizedBox(height: 15),

                const Text(
                  "No orders yet",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "Hit the orange button down\nbelow to create an order",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, color: Colors.black54),
                ),
              ],
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
          child: SizedBox(
            width: double.infinity,
            height: 65,
            child: PrimaryButton(
              text: "Start Shopping",
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCartView() {
    return Column(
      children: [
        const SizedBox(height: 10),
        const Text(
          "☞ swipe on an item",
          style: TextStyle(color: Colors.black54, fontSize: 14),
        ),
        const SizedBox(height: 15),

        Expanded(
          child: ListView.builder(
            itemCount: widget.products.length,
            itemBuilder: (context, index) {
              final p = widget.products[index];

              return Slidable(
                key: ValueKey(p.id),

                endActionPane: ActionPane(
                  motion: const DrawerMotion(),
                  extentRatio: 0.40,
                  children: [
                    CustomSlidableAction(
                      backgroundColor: Colors.transparent,
                      onPressed: (_) {},
                      autoClose: false,
                      padding: const EdgeInsets.only(right: 8),
                      child: _circleButton(
                        icon: WishlistService.isWishlisted(p.id)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        onTap: () {
                          WishlistService.toggle(p.id);
                          setState(() {});
                        },
                      ),
                    ),

                    CustomSlidableAction(
                      backgroundColor: Colors.transparent,
                      onPressed: (_) {},
                      autoClose: true,
                      padding: const EdgeInsets.only(left: 8),
                      child: _circleButton(
                        icon: Icons.delete_outline,
                        onTap: () {
                          setState(() {
                            widget.products.removeAt(index);
                          });
                        },
                      ),
                    ),
                  ],
                ),

                child: CartItem(
                  product: p,
                  quantity: quantities[p.id]!,
                  onAdd: () =>
                      setState(() => quantities[p.id] = quantities[p.id]! + 1),
                  onRemove: () {
                    if (quantities[p.id]! > 1) {
                      setState(() => quantities[p.id] = quantities[p.id]! - 1);
                    }
                  },
                ),
              );
            },
          ),
        ),

        // TOTAL PRICE DISPLAY
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Total", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              Text(
                formatPrice(getTotalPrice()),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: SizedBox(
            width: double.infinity,
            height: 65,
            child: PrimaryButton(
              text: "Complete Order",
              onPressed: () {
                final int total = getTotalPrice();

                Navigator.pushNamed(
                  context,
                  '/delivery',
                  arguments: total,
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _circleButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 55,
        height: 55,
        decoration: const BoxDecoration(
          color: Colors.redAccent,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }
}
