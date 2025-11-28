import 'package:flutter/material.dart';
import 'package:madefork_app/utils/app_colors.dart';

class OptionItem extends StatelessWidget {
  final String title;
  final String value;
  final String groupValue;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final Function(String) onSelect;

  const OptionItem({
    super.key,
    required this.title,
    required this.value,
    required this.groupValue,
    this.icon,
    this.backgroundColor,
    this.iconColor,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onSelect(value),
      child: Row(
        children: [
          Radio(
            value: value,
            // ignore: deprecated_member_use
            groupValue: groupValue,
            activeColor: AppColors.primary,
            // ignore: deprecated_member_use
            onChanged: (v) => onSelect(v!),
          ),

          if (icon != null)
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (backgroundColor ?? Colors.grey.withValues(alpha: .15)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: iconColor ?? Colors.grey,
              ),
            ),

          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          )
        ],
      ),
    );
  }
}


