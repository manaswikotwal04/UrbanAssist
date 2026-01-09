import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:urban_assist/model/project_model.dart';
import 'package:urban_assist/view/Payment.dart';
import 'package:urban_assist/view/summary_page_screen.dart';

class CartPage extends StatefulWidget {
  // final CollectionReference cartRef =
  //     FirebaseFirestore.instance.collection("facialCardsCollection");

  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    getFireData();
    log("in init state");
  }

  List<ProjectModel> firebaseList = [];
  void getFireData() async {
    log("getFiredata function");
    QuerySnapshot responce = await FirebaseFirestore.instance
        .collection("itemCardsCollection")
        .orderBy("time")
        .get();
    firebaseList.clear();
    log("before for loop");
    // for(int i=0 ; i<responce.docs.length; i++){
    //   print("${responce.docs[i]["facialTitle"]}");

    //   firebaseList.add(
    //     FacialModel(facialImage: responce.docs[i]['facialImage'], facialTitle: responce.docs[i]['facialTitle'], facialPrice: responce.docs[i]['facialPrice'], facialEstTime: responce.docs[i]['facialEstTime'], facialDiscription:responce.docs[i]['facialDiscription']),
    //   );
    // }
    // setState(() {});
    for (var value in responce.docs) {
      firebaseList.add(ProjectModel(
          itemImage: value['itemImage'],
          itemTitle: value['itemTitle'],
          itemPrice: value['itemPrice'],
          itemEstTime: value['itemEstTime'],
          itemDiscription: value['itemDiscription'],
          id: value.id,
          time: value["time"]));
      // setState(() {});
      // log("inside for loop");
      setState(() {});
    }
    log("before set state");
    setState(() {});
    log("after set state");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Facial Services Cart'),
      ),
      body: ListView.builder(
        itemCount: firebaseList.length,
        itemBuilder: (context, index) {
          return Container(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.grey[100]),
                    child: Row(
                      children: [
                        Image.asset(
                          firebaseList[index].itemImage,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(firebaseList[index].itemTitle),
                            Text(firebaseList[index].itemPrice),
                            Text(firebaseList[index].itemEstTime),
                            SizedBox(
                                height: 20,
                                width: 100,
                                child:
                                    Text(firebaseList[index].itemDiscription)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    await FirebaseFirestore.instance
                        .collection("itemCardsCollection")
                        .doc(firebaseList[index].id)
                        .delete();
                    firebaseList.removeAt(index);
                    setState(() {});
                  },
                  child: const Text("delete"),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return Summary();
                    }));
                    setState(() {});
                  },
                  child: Text("Book now"),
                ),
              ],
            ),
          );
          // return Card(
          //   elevation: 4,
          //   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          //   child: Padding(
          //     padding: const EdgeInsets.all(16.0),
          //     child: Row(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         // Display the image
          //         if (firebaseList[index]['facialImage'] != null)
          //           Image.asset(
          //             firebaseList[index]['facialImage'],
          //             height: 100,
          //             width: 100,
          //             fit: BoxFit.cover,
          //             errorBuilder: (context, error, stackTrace) {
          //               return const Icon(Icons.image_not_supported, size: 150);
          //             },
          //           ),
          //         const SizedBox(width: 8),

          //         // Display the title
          //         Column(
          //           crossAxisAlignment: CrossAxisAlignment.start,
          //           children: [
          //             Text(
          //               firebaseList[index]['facialTitle'] ??
          //                   'Unknown Facial Service',
          //               style: const TextStyle(
          //                 fontSize: 10,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //             const SizedBox(height: 8),

          //             // Display the price
          //             Text(
          //               'Price: \$${firebaseList[index]['facialPrice'] ?? '0.00'}',
          //               style: const TextStyle(fontSize: 10),
          //             ),
          //             const SizedBox(height: 8),

          //             // Display the estimated time
          //             Text(
          //               'Estimated Time: ${firebaseList[index]['facialEstTime'] ?? 'N/A'}',
          //               style: const TextStyle(fontSize: 10),
          //             ),
          //             const SizedBox(height: 8),

          //             // Display the description
          //             SizedBox(
          //               height: 40,
          //               width: 200,
          //               child: Text(
          //                 'Description: ${firebaseList[index]['facialDiscription'] ?? 'No description available.'}',
          //                 style:
          //                     const TextStyle(fontSize: 10, color: Colors.grey),
          //               ),
          //             ),
          //             ElevatedButton(
          //                 onPressed: () async {
          //                   await FirebaseFirestore.instance
          //                       .collection("facialCardsCollection")
          //                       .doc(firebaseList[index]["id"])
          //                       .delete();
          //                   firebaseList.removeAt(index);
          //                   setState(() {});
          //                 },
          //                 child: const Text("delete"))
          //           ],
          //         ),
          //       ],
          //     ),
          //   ),
          // );
        },
      ),
    );
  }
}
