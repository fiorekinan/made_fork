import 'package:intl/intl.dart';

class ProductsModel {
  final int id;
  final String title;
  final String description;
  final String images;
  final String category;
  final int price;

  ProductsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.images,
    required this.category,
    required this.price,
  });

  String getFormattedPrice() {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(price);
  }
}
