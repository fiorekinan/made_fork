import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:madefork_app/check%20out/widgets/primary_button.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/utils/app_colors.dart';
import 'package:madefork_app/wishlist/components/wishlist_item.dart';
import 'package:madefork_app/wishlist/components/wishlist_service.dart';

class WishlistScreen extends StatefulWidget {
  final List<ProductsModel> products;

  const WishlistScreen({super.key, required this.products});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  Widget build(BuildContext context) {
    final bool isEmpty = widget.products.isEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/main');
          },
        ),
        title: const Text(
          "Wishlist",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),

      body: isEmpty ? _buildEmptyView(context) : _buildWishlistView(),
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
                  Icons.favorite_border,
                  color: AppColors.textColor.withValues(alpha: .5),
                  size: 100,
                ),

                const SizedBox(height: 15),

                const Text(
                  "No wishlists yet",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "Hit the orange button down\nbelow to Add your first wishlist",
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
              text: "Start Adding",
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWishlistView() {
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
                      autoClose: false,
                      padding: const EdgeInsets.only(right: 8),
                      onPressed: (_) {},
                      child: _circleButtonDisabled(icon: Icons.favorite),
                    ),

                    CustomSlidableAction(
                      backgroundColor: Colors.transparent,
                      autoClose: true,
                      padding: const EdgeInsets.only(left: 8),
                      onPressed: (_) {},
                      child: _circleButton(
                        icon: Icons.delete_outline,
                        onTap: () {
                          setState(() {
                            widget.products.removeAt(index);
                            WishlistService.remove(p.id);
                          });
                        },
                      ),
                    ),
                  ],
                ),

                child: WishlistItem(product: p),
              );
            },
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
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }

  Widget _circleButtonDisabled({required IconData icon}) {
    return Container(
      width: 55,
      height: 55,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 26),
    );
  }
}
