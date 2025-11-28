import 'package:flutter/material.dart';
import 'package:madefork_app/detail/detail_screen.dart';
import 'package:madefork_app/home/components/menu_card_widget.dart';
import 'package:madefork_app/models/products_model.dart';


class SearchMenu extends StatefulWidget {
  const SearchMenu({super.key});


  @override
  State<SearchMenu> createState() => _SearchMenuState();
}


class _SearchMenuState extends State<SearchMenu> {
  TextEditingController controller = TextEditingController();


  final List<Map<String, dynamic>> foods = [
    {
      "name": "beefteriyaki",
      "price": "₦1,900",
      "image": "beefteriyaki.png",
    },
    {
      "name": "Egg and\ncucumber…",
      "price": "₦1,900",
      "image": "egg and cucumber.png",
    },
    {
      "name": "Fish",
      "price": "₦1,900",
      "image": "fish.png",
    },
    {
      "name": "Fried Chicken",
      "price": "₦1,900",
      "image": "fried chicken.png",
    },
    {
      "name": "Nacos",
      "price": "₦1,900",
      "image": "nacosmybe.png",
    },
    {
      "name": "Nasi",
      "price": "₦1,900",
      "image": "nasi.png",
    },
    {
      "name": "noodles",
      "price": "₦1,900",
      "image": "noodles.png",
    },
    {
      "name": "Sate",
      "price": "₦1,900",
      "image": "ohsate.png",
    },
    {
      "name": "Risol",
      "price": "₦1,900",
      "image": "risoltaiki.png",
    },
  ];


  List<Map<String, dynamic>> results = [];


  @override
  void initState() {
    super.initState();
    results = foods;
  }


  void searchFood(String query) {
    final filtered = foods.where((item) {
      return item["name"].toLowerCase().contains(query.toLowerCase());
    }).toList();


    setState(() {
      results = filtered;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 35),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_ios_new, size: 18),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onChanged: searchFood,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search food...",
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(50),
                  ),
                ),
                child: Column(
                  children: [
                    if (results.isNotEmpty)
                      Text(
                        "Found ${results.length} results",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                        ),
                      ),


                    SizedBox(height: 15),


                    // GRID
                    Expanded(
                      child: results.isEmpty
                          ? _buildEmptyView()
                          : _buildResultsGrid(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 150, color: Colors.grey.shade400),
          SizedBox(height: 18),
          Text(
            "Item not found",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 6),
          Text(
            "Try searching the item with\na different keyword.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          )
        ],
      ),
    );
  }


  Widget _buildResultsGrid() {
  return GridView.builder(
    padding: EdgeInsets.only(top: 10),
    itemCount: results.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 50,
      crossAxisSpacing: 24,
      childAspectRatio: 0.75,
    ),
    itemBuilder: (_, i) {
      final item = results[i];

      return MenuCardWidget(
        images: item["image"],
        name: item["name"],
        price: item["price"],
        onTap: () {

          // Convert "₦1,900" -> 1900
          final priceInt = int.parse(
            item["price"].replaceAll(RegExp(r'[^0-9]'), ''),
          );

          final product = ProductsModel(
            id: i,
            title: item["name"],
            description: "No description available",
            images: "assets/images/${item['image']}",
            category: "Food",
            price: priceInt,
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(product: product),
            ),
          );
        },
      );
    },
  );
}

}