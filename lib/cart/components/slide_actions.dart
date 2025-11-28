import 'package:flutter/material.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/utils/app_colors.dart';
import 'package:madefork_app/wishlist/components/wishlist_service.dart';

class SlideActions extends StatelessWidget {
  final ProductsModel product;
  final VoidCallback onDelete;

  const SlideActions({
    super.key,
    required this.product,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: _circleButton(
              icon: WishlistService.isWishlisted(product.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
              onTap: () {
                WishlistService.isWishlisted(product.id);
              },
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: _circleButton(
              icon: Icons.delete_outline,
              onTap: onDelete,
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary
        ),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }
}
