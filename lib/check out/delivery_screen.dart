import 'package:flutter/material.dart';
import 'package:madefork_app/check out/widgets/delivery_method_card.dart';
import 'package:madefork_app/check out/widgets/primary_button.dart';

// FORMAT HARGA (Rp)
String formatPrice(int price) {
  return "Rp ${price.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match m) => "${m[1]}.",
    )}";
}

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  String selectedDelivery = 'door';

  @override
  Widget build(BuildContext context) {
    // TERIMA TOTAL DARI CART
    final args = ModalRoute.of(context)!.settings.arguments;
    final int totalPrice = (args is int) ? args : 0;

    return Scaffold(
      backgroundColor: Color(0xfff5f5f7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: Text(
                      "Checkout",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 28),

              Text(
                "Delivery",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
              ),

              SizedBox(height: 25),

              // ADDRESS
              Row(
                children: [
                  Text(
                    "Address details",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      "change",
                      style: TextStyle(
                        color: Color(0xfff27946),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Marvis Kparobo",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Divider(color: Colors.black12, thickness: 1, height: 20),
                    Text(
                      "Km 5 refinery road opposite re\npublic road, effurun, delta state",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                    Divider(color: Colors.black12, thickness: 1, height: 20),
                    Text(
                      "+234 9011039271",
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 28),

              Text(
                "Delivery method.",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),

              SizedBox(height: 12),

              DeliveryMethodCard(
                selected: selectedDelivery,
                onChanged: (v) => setState(() => selectedDelivery = v),
              ),

              SizedBox(height: 30),

              // TOTAL (NOW FORMATTED)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total", style: TextStyle(fontSize: 16)),
                  Text(
                    formatPrice(totalPrice),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

             SizedBox(height: 35),

              // NEXT BUTTON
              SizedBox(
                width: double.infinity,
                height: 68,
                child: PrimaryButton(
                  text: "Proceed to payment",
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/payment',
                      arguments: totalPrice, // KIRIM TOTAL KE PAYMENT
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
