import 'package:flutter/material.dart';
import 'option_item.dart';

class DeliveryMethodCard extends StatelessWidget {
  final String selected;
  final Function(String) onChanged;

  const DeliveryMethodCard({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          OptionItem(
            title: "Door delivery",
            value: "door",
            groupValue: selected,
            onSelect: onChanged,
          ),
          Divider(color: Colors.grey.shade300),
          OptionItem(
            title: "Pick up",
            value: "pickup",
            groupValue: selected,
            onSelect: onChanged,
          ),
        ],
      ),
    );
  }
}
