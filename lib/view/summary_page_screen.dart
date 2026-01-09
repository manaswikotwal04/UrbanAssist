import 'package:flutter/material.dart';
import 'package:urban_assist/view/address_details.dart';

/*
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PaymentSummaryScreen(),
    );
  }
}
*/
class PaymentSummaryScreen extends StatefulWidget {
  @override
  _PaymentSummaryScreenState createState() => _PaymentSummaryScreenState();
}

class _PaymentSummaryScreenState extends State<PaymentSummaryScreen> {
  String selectedPaymentMethod = 'online';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment Summary",
            style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 6, 39, 67),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Text and Image Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Text 1", style: TextStyle(fontSize: 16)),
                      SizedBox(height: 8),
                      Text("Text 2", style: TextStyle(fontSize: 16)),
                      SizedBox(height: 8),
                      Text("Text 3", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey[300], // Placeholder for image
                    child: const Center(child: Text("IMG")),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Payment Summary Section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Payment Summary",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Item Total:", style: TextStyle(fontSize: 16)),
                        Text("₹ 1000", style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Tax:", style: TextStyle(fontSize: 16)),
                        Text("₹ 100", style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total:",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        Text("₹ 1100",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Payment Method Section
              const Text("Payment Method",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Radio<String>(
                    value: 'cash',
                    groupValue: selectedPaymentMethod,
                    onChanged: (value) {
                      setState(() {
                        selectedPaymentMethod = value!;
                      });
                    },
                  ),
                  const Text("Cash on Delivery",
                      style: TextStyle(fontSize: 16)),
                ],
              ),
              Row(
                children: [
                  Radio<String>(
                    value: 'online',
                    groupValue: selectedPaymentMethod,
                    onChanged: (value) {
                      setState(() {
                        selectedPaymentMethod = value!;
                      });
                    },
                  ),
                  const Text("Online Payment", style: TextStyle(fontSize: 16)),
                ],
              ),
              const Text(
                "Cancellation Policy",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                  height: 138,
                  width: 340,
                  child: Text(
                      "Your satisfaction is our priority. If you need to cancel your order, please review our cancellation policy: Orders can be canceled before shipping or preparation begins. Once shipped or processed, cancellations may not be possible. Thank you for understanding!")),
              // Buttons Section
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     ElevatedButton(
              //       onPressed: () {
              //         // Cancel order logic
              //       },
              //       style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              //       child: Text("Cancel Order"),
              //     ),
              //     ElevatedButton(
              //       onPressed: () {
              //         // Address button logic
              //       },
              //       child: Text("Address"),
              //     ),
              //   ],
              // ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) {
                    return const Addressdetails();
                  }));
                  setState(() {});
                },
                child: Container(
                  height: 40,
                  width: 450,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color.fromARGB(255, 39, 6, 67),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Text(
                      "Add Address Details",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
