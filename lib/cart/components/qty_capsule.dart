import 'package:flutter/material.dart';
import 'package:madefork_app/utils/app_colors.dart';

class QtyCapsule extends StatelessWidget {
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const QtyCapsule({
    super.key,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onRemove,
            child: Icon(Icons.remove, color: Colors.white, size: 20),
          ),
          SizedBox(width: 15),
          Text(
            quantity.toString(),
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 15),
          GestureDetector(
            onTap: onAdd,
            child: Icon(Icons.add, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}
