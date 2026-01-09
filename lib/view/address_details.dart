import 'package:flutter/material.dart';

import 'package:urban_assist/controller/sqflite_controller.dart';
import 'package:urban_assist/view/manage_address_screen.dart';

class Addressdetails extends StatefulWidget {
  const Addressdetails({super.key});

  @override
  State<Addressdetails> createState() => _AddressdetailsState();
}

class _AddressdetailsState extends State<Addressdetails> {
  @override
  void initState() {
    super.initState();
    DBconection();
  }

  final TextEditingController _Namecontroller = TextEditingController();
  final TextEditingController _Mobilecontroller = TextEditingController();
  final TextEditingController _Emailcontroller = TextEditingController();
  final TextEditingController _Addresscontroller = TextEditingController();
  final TextEditingController _Citycontroller = TextEditingController();
  void clearData() {
    _Namecontroller.clear();
    _Mobilecontroller.clear();
    _Emailcontroller.clear();
    _Addresscontroller.clear();
    _Citycontroller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Details"),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const Address();
                }));
              },
              icon: const Icon(Icons.shopping_cart_rounded))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              controller: _Namecontroller,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _Mobilecontroller,
              decoration: const InputDecoration(
                labelText: 'Mobile',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _Emailcontroller,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _Addresscontroller,
              decoration: const InputDecoration(
                labelText: 'Address',
                hintText: "Ftno,Building,Landmark",
                hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _Citycontroller,
              decoration: const InputDecoration(
                labelText: 'City',
                hintText: 'City ,Pincode',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                AddressModel obj = AddressModel(
                    Name: _Namecontroller.text,
                    Mobile: _Mobilecontroller.text,
                    Email: _Emailcontroller.text,
                    Address: _Addresscontroller.text,
                    City: _Citycontroller.text);

                insertAddressData(obj);

                clearData();
                setState(() {});
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
