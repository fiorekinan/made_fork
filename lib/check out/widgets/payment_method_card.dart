import 'package:flutter/material.dart';
import 'option_item.dart';

class PaymentMethodCard extends StatelessWidget {
  final String selected;
  final Function(String) onChanged;

  const PaymentMethodCard({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          OptionItem(
            title: "Card",
            value: "card",
            groupValue: selected,
            icon: Icons.credit_card,
            backgroundColor: Color(0xFFEB4796),
            iconColor: Colors.white,
            onSelect: onChanged,
          ),

          Divider(color: Colors.grey.shade300),

          OptionItem(
            title: "Bank account",
            value: "bank",
            groupValue: selected,
            icon: Icons.account_balance,
            backgroundColor: Color(0xFFF47B0A),
            iconColor: Colors.white,
            onSelect: onChanged,
          ),
        ],
      ),
    );
  }
}
