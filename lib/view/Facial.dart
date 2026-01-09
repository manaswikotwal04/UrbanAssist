import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:urban_assist/model/project_model.dart';
import 'package:urban_assist/view/cart_page_ui.dart';

class Facial extends StatefulWidget {
  const Facial({super.key});

  @override
  State<Facial> createState() => _FacialState();
}

class _FacialState extends State<Facial> {
  int count = 0;

  int cost = 200;

  /*
   //ACCESS FROM LIST
   List<int> costRs =[ 2000, 4000,6000,8000,10000];



  */
  void calculatePrice() {
    print("cost:${count * cost}");
    setState(() {
      cost = cost * count;
    });
  }

  void incrementCount() {
    if (count < 0) {
      setState(() {
        count++;
        calculatePrice();
      });
    }
  }

  void decrementCount() {
    if (count > 0) {
      setState(() {
        count--;
        calculatePrice();
      });
    }
  }

  void openBottomSheet() {
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        )),
        builder: (context) {
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setStateBottomSheet) {
            return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                  top: 12,
                  right: 12,
                  left: 12,
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(
                              width: 20,
                            ),
                            GestureDetector(
                                onTap: () {
                                  if (count > 0) {
                                    setStateBottomSheet(() {
                                      count--;
                                    });
                                  }
                                },
                                child: const Icon(Icons.remove)),
                            const SizedBox(
                              width: 10,
                            ),
                            Container(
                                height: 40,
                                width: 40,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: const Color.fromARGB(
                                  255,
                                  6,
                                  39,
                                  67,
                                ))),
                                child: Text("$count",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black))),
                            const SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                setStateBottomSheet(() {
                                  count++;
                                });
                              },
                              child: const Icon(Icons.add),
                            ),
                            const SizedBox(
                              width: 60,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.currency_rupee,
                                  size: 23,
                                  weight: 700,
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    calculatePrice();
                                  },
                                  child: Text(
                                    "${cost * count}",
                                    style: const TextStyle(
                                        fontSize: 23,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            )
                          ]),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(
                            height: 50,
                            width: 320,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 6, 39, 67),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(
                                      MaterialPageRoute(builder: (context) {
                                    return const CartPage();
                                  }));
                                  setState(() {});
                                },
                                child: const Text("View Cart",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    )),
                              ),
                            )),
                      ),
                      const SizedBox(
                        height: 10,
                      )
                    ]));
          });
        });
  }

  List<ProjectModel> itemCards = [
    ProjectModel(
      itemImage: "assets/Manaswi/facial2.jpg",
      itemTitle: "O3+ Facial",
      itemPrice: "1000",
      itemEstTime: "Time :45min",
      itemDiscription:
          "Target dark spots & uneven skin tone for radiant & glowy skin",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/fruitfacial.jpeg",
      itemTitle: "Fruit Facial ",
      itemPrice: "1500",
      itemEstTime: "Time :1h 29 min",
      itemDiscription:
          "Target dark spots & uneven skin tone for radiant & glowy skin",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/cleanup1.jpg",
      itemTitle: "Face Cleanup",
      itemPrice: "1500",
      itemEstTime: "Time :1h 29min",
      itemDiscription:
          "Target dark spots & uneven skin tone for radiant & glowy skin",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/handwax.jpg",
      itemTitle: "Full arms Waxing",
      itemPrice: "350",
      itemEstTime: "Time :25min",
      itemDiscription:
          "Target dark spots & uneven skin tone for radiant & glowy skin",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/legwax.jpeg",
      itemTitle: "Full leg Waxing",
      itemPrice: "500",
      itemEstTime: "Time :25min",
      itemDiscription:
          "Target dark spots & uneven skin tone for radiant & glowy skin",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Manaswi/facewax.jpeg",
      itemTitle: "Face Wax Service",
      itemPrice: "150",
      itemEstTime: "Time :45min",
      itemDiscription:
          "Target dark spots & uneven skin tone for radiant & glowy skin",
      time: DateTime.now(),
    )
  ];

  // Future<void> saveModelToFirestore(List<FacialModel> facialCards) async {
  //   final FirebaseFirestore firestore = FirebaseFirestore.instance;

  //   for (FacialModel model in facialCards) {
  //     try {
  //       await firestore
  //           .collection("facialCardsCollection")
  //           .doc(model.facialTitle)
  //           .set(model.facialMap());
  //     } catch (e) {
  //       log("Error saving ${model.facialTitle}:$e");
  //     }
  //   }
  // }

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
                                              "itemImage":
                                                  itemCards[index].itemImage,
                                              "itemTitle":
                                                  itemCards[index].itemTitle,
                                              "itemPrice":
                                                  itemCards[index].itemPrice,
                                              "itemEstTime":
                                                  itemCards[index].itemEstTime,
                                              "itemDiscription":
                                                  itemCards[index]
                                                      .itemDiscription,
                                              "time": itemCards[index].time
                                            };
                                            FirebaseFirestore.instance
                                                .collection(
                                                    "itemCardsCollection")
                                                .add(fireCart);

                                            log("data added to firestore");
                                            openBottomSheet();
                                            // Navigator.of(context).push(
                                            //     MaterialPageRoute(
                                            //         builder: (context) {
                                            //   return const CartPage();
                                            // }));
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
