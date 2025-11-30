import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Color(0xFFF2F2F2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item(index: 0, icon: Icons.home_rounded),
          _item(index: 1, icon: Icons.favorite_border_rounded),
          _item(index: 2, icon: Icons.shopping_cart_rounded),
          _item(index: 3, icon: Icons.person_2_rounded),
        ],
      ),
    );
  }

  Widget _item({required int index, required IconData icon}) {
    bool active = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Icon(
        icon,
        size: 28,
        color: active ? Color(0xFFFF6A3D) : Colors.grey,
      ),
    );
  }
}


