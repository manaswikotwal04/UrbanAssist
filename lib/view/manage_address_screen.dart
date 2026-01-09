import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:urban_assist/controller/sqflite_controller.dart';

class Address extends StatefulWidget {
  const Address({super.key});

  @override
  State<Address> createState() => _AddressState();
}

class _AddressState extends State<Address> {
  @override
  void initState() {
    DBconection();

    Future.delayed(const Duration(seconds: 1), () async {
      await getData();
    });

    super.initState();
  }

  List<Map> getDataList = [];
  Future<void> getData() async {
    getDataList = await getAddressCart();
    log("INIT STATE ${getDataList}");
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            " Order History",
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 6, 9, 67),
        ),
        body: ListView.builder(
            itemCount: getDataList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.all(15),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          offset: const Offset(10, 10),
                          blurRadius: 10),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Name: ${getDataList[index]['Name']}'),
                      Text('Mobile:${getDataList[index]['Mobile']}'),
                      Text('Email: ${getDataList[index]['Email']}'),
                      Text('Address : ${getDataList[index]['City']}'),
                      Text('City: ${getDataList[index]['Interestedin']} '),
                      IconButton(
                          onPressed: () async {
                            await deleteOrderData(
                                getDataList[index]["AddressId"]);
                            setState(() {
                              getDataList.remove(getDataList[index]);
                            });
                            getData();
                          },
                          icon: Icon(Icons.delete))
                    ],
                  ),
                ),
              );
            })
        // Column(
        //   children: [
        //     GestureDetector(
        //       onTap: () {
        //         getData();
        //         log("$getDataList");
        //       },
        //       child: Container(
        //         child: Text("Get"),
        //       ),
        //     ),
        // Text('${getDataList[0]['Name']}'),
        // Text('${getDataList[0]['Mobile']}'),
        // Text(' ${getDataList[position]['Email']}'),
        // Text('${getDataList[position]['City']}'),
        // Text('${getDataList[position]['Interestedin']} '),

        );
  }
}
  // ListView Address() {
  //   return ListView.builder(
  //     itemCount: getDataList.length,
  //     itemBuilder: (BuildContext context, int position) {
  //       return Container(
  //         height: 200,
  //         width: 380,
  //         child: Column(
  //           children: [
  //             Text('${getDataList[position]['Name']}'),
  //             Text('${getDataList[position]['Mobile']}'),
  //             Text(' ${getDataList[position]['Email']}'),
  //             Text('${getDataList[position]['City']}'),
  //             Text('${getDataList[position]['Interestedin']} '),
  //             Icon(
  //               Icons.delete,
  //               color: Colors.grey,
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

