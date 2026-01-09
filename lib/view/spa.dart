import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:urban_assist/model/project_model.dart';
import 'package:urban_assist/view/cart_page_ui.dart';

class Spa extends StatefulWidget {
  const Spa({super.key});

  @override
  State<Spa> createState() => _HairState();
}

class _HairState extends State<Spa> {
  //Spa
  List<ProjectModel> itemCards = [
    ProjectModel(
      itemImage: "assets/Manaswi/luxe.jpg",
      itemTitle: "Ayurveda",
      itemPrice: "800",
      itemEstTime: "Time :59min",
      itemDiscription: "Ancient technique,Ayurvedic oils,Massage",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/sparelief.jpg",
      itemTitle: "Prime ",
      itemPrice: "1500",
      itemEstTime: "Time :1h 29min",
      itemDiscription:
          "Expert therapists | Essential oils |Stress Relief Massage",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/primespa.jpg",
      itemTitle: "Luxe Spa",
      itemPrice: "2500",
      itemEstTime: "Time :1h 29min",
      itemDiscription: "Sublime therapy | Top therapists | Luxury Therapies",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/manicure1.jpg",
      itemTitle: "Manicure Service",
      itemPrice: "350",
      itemEstTime: "Time :25min",
      itemDiscription: "AVL sea-algae manicure",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/pedicure1.jpg",
      itemTitle: "PEdicure Service",
      itemPrice: "500",
      itemEstTime: "Time :25min",
      itemDiscription: "AVL sea-algae manicure",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/threading1.jpg",
      itemTitle: "Threading ",
      itemPrice: "150",
      itemEstTime: "Time :10min",
      itemDiscription:
          "Finest thread for high-precision threading & describe eyebrow",
      time: DateTime.now(),
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: itemCards.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 150,
                width: 300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    offset: const Offset(10, 10),
                                    blurRadius: 10),
                              ],
                            ),
                            child: Image.asset(
                              itemCards[index].itemImage,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        SizedBox(
                          height: 110,
                          width: 250,
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      itemCards[index].itemTitle,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const Spacer(),
                                    SizedBox(
                                      height: 25,
                                      width: 80,
                                      child: ElevatedButton(
                                          onPressed: () {
                                            Map<String, dynamic> fireCart = {};
                                            fireCart = {
                                              "itemImage": itemCards[index]
                                                  .itemImage,
                                              "itemTitle": itemCards[index]
                                                  .itemTitle,
                                              "itemPrice": itemCards[index]
                                                  .itemPrice,
                                              "itemEstTime":
                                                  itemCards[index]
                                                      .itemEstTime,
                                              "itemDiscription":
                                                  itemCards[index]
                                                      .itemDiscription,
                                              "time": itemCards[index].time
                                            };
                                            FirebaseFirestore.instance
                                                .collection(
                                                    "itemCardsCollection")
                                                . add(fireCart);
                                               
                                            log("data added to firestore");
                                            Navigator.of(context).push(
                                                MaterialPageRoute(
                                                    builder: (context) {
                                              return const CartPage();
                                            }));
                                            setState(() {});
                                          },
                                          child: const Text(
                                            "Add",
                                            style:
                                                TextStyle(color: Colors.black),
                                          )),
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.currency_rupee,
                                      size: 15,
                                      weight: 500,
                                    ),
                                    Text(
                                      itemCards[index].itemPrice,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    const Icon(
                                      Icons.circle,
                                      size: 5,
                                      color: Colors.grey,
                                    ),
                                    Text(
                                      itemCards[index].itemEstTime,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(
                                  height: 4,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.circle,
                                      size: 5,
                                      color: Colors.grey,
                                    ),
                                    Expanded(
                                      child: Text(
                                        itemCards[index].itemDiscription,
                                        style: const TextStyle(
                                            fontSize: 8, color: Colors.grey),
                                      ),
                                    ),
                                  ],
                                ),
                              ]),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
       
      ),
    );
  }
}
