import 'package:flutter/material.dart';
import 'package:madefork_app/check out/widgets/delivery_method_card.dart';
import 'package:madefork_app/check out/widgets/payment_method_card.dart';
import 'package:madefork_app/check out/widgets/primary_button.dart';

// FORMAT HARGA (Rp)
String formatPrice(int price) {
  return "Rp ${price.toString().replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
    (match) => "${match[1]}.",
  )}";
}

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedPayment = 'card';
  String selectedDelivery = 'door';

  @override
  Widget build(BuildContext context) {
    // TERIMA TOTAL DARI DELIVERY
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
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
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
                "Payment",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
              ),

              SizedBox(height: 25),

              Text(
                "Payment method",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),

              SizedBox(height: 12),

              PaymentMethodCard(
                selected: selectedPayment,
                onChanged: (v) => setState(() => selectedPayment = v),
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

              // TOTAL (SUDAH FORMAT Rp)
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

              // BUTTON
              SizedBox(
                width: double.infinity,
                height: 68,
                child: PrimaryButton(
                  text: "Make an Order!",
                  onPressed: () {
                    Navigator.pushNamed(context, '/main');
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
