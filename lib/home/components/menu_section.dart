import 'package:flutter/material.dart';
import 'package:madefork_app/home/components/menu_card.dart';
import 'package:madefork_app/models/products_model.dart';
import 'package:madefork_app/data/product_data.dart';

class MenuSection extends StatefulWidget {
  const MenuSection({super.key});

  @override
  State<MenuSection> createState() => _MenuSectionState();
}

class _MenuSectionState extends State<MenuSection> {
  int selectedIndex = 0;

  final List<String> categories = [
    "Foods",
    "Brunch",
    "Snacks",
    "Sauce",
  ];

  @override
  Widget build(BuildContext context) {
    List<ProductsModel> currentList = products
        .where((p) =>
            (p.category.toLowerCase()) ==
            categories[selectedIndex].toLowerCase())
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 55,
          child: Center(
            child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 35),
              itemBuilder: (context, index) {
                final bool active = index == selectedIndex;

                return GestureDetector(
                  onTap: () {
                    setState(() => selectedIndex = index);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        categories[index],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              active ? FontWeight.bold : FontWeight.w500,
                          color: active
                              ? Colors.red
                              : Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (active)
                        Container(
                          height: 3,
                          width: 45,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        )
                    ],
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 25),
        SizedBox(
          height: 320,
          child: Center(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: currentList.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (context, index) {
                final item = currentList[index];
                return MenuCard(product: item);
              },
            ),
          ),
        ),
      ],
    );
  }
}
