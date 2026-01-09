import 'package:flutter/material.dart';
import 'package:urban_assist/view/Beard.dart';
import 'package:urban_assist/view/Facial.dart';
import 'package:urban_assist/view/MenSpa.dart';
import 'package:urban_assist/view/Menfacial.dart';
import 'package:urban_assist/view/hair.dart';
import 'package:urban_assist/view/spa.dart';



class Beauty extends StatefulWidget {
  const Beauty({super.key});

  @override
  State<Beauty> createState() => _BeautyState();
}

class _BeautyState extends State<Beauty> {

  @override
  Widget build(BuildContext context) {
    // TextEditingController Searchcontroller = TextEditingController();
    // String? search;
    

    return Scaffold(
        appBar: AppBar(
          title: const Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search),
                hintText: "search",
                hintStyle: TextStyle(
                  color: Colors.grey,
                ),
                border: OutlineInputBorder(),
              ),
            ),
          ),
        ),
        body: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 180,
                          width: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: const LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Colors.red,
                                  Colors.pink,
                                ]),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 30,
                                      ),
                                     const  Text(
                                        "Perfect look with Rica & O3+",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                     const  Text(
                                        "Waxing & facial",
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      const SizedBox(width: 20),
                                      Container(
                                        height: 25,
                                        width: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Navigator.of(context).push(
                                                MaterialPageRoute(
                                                    builder: (context) {
                                              return const Facial();
                                            }));
                                          },
                                          child: const Text(
                                            "Book Now",
                                            style: TextStyle(fontSize: 8),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Image.asset(
                                  "assets/Manaswi/sanon.png",
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 180,
                          width: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: const LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color.fromARGB(255, 236, 100, 9),
                                  Color.fromARGB(255, 241, 188, 14),
                                ]),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 30,
                                      ),
                                     const  Text(
                                        "Unleash Your Inner Beauty ",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                      const Text(
                                        "Hair Dresser & Makeup ",
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      const SizedBox(width: 20),
                                      Container(
                                        height: 25,
                                        width: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Navigator.of(context).push(
                                                MaterialPageRoute(
                                                    builder: (context) {
                                              return const Hair();
                                            }));
                                          },
                                          child: const Text(
                                            "Book Now",
                                            style: TextStyle(fontSize: 8),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Image.asset(
                                  "assets/Manaswi/priyanka.png",
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 180,
                          width: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: const LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color.fromARGB(255, 202, 185, 4),
                                  Color.fromARGB(255, 96, 93, 2),
                                ]),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 30,
                                      ),
                                     const  Text(
                                        "Let Go, Breathe Deep Reconnect with Peace.",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                     const  Text(
                                        "Spa/Manicure/pedicure",
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      const SizedBox(width: 20),
                                      Container(
                                        height: 25,
                                        width: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Navigator.of(context).push(
                                                MaterialPageRoute(
                                                    builder: (context) {
                                              return const Spa();
                                            }));
                                          },
                                          child: const Text(
                                            "Book Now",
                                            style: TextStyle(fontSize: 8),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Image.asset(
                                  "assets/Manaswi/spa-.png",
                                  width: 140,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 180,
                          width: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: const LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color.fromARGB(255, 53, 53, 1),
                                  Color.fromARGB(255, 112, 97, 10),
                                ]),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 30,
                                      ),
                                      const Text(
                                        "Elevate Your Look. Own the Day.",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                    const   Text(
                                        "Haircut & Beard Shaving",
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      const SizedBox(width: 20),
                                      Container(
                                        height: 25,
                                        width: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Navigator.of(context).push(
                                                MaterialPageRoute(
                                                    builder: (context) {
                                              return const Beard();
                                            }));
                                          },
                                          child: const Text(
                                            "Book Now",
                                            style: TextStyle(fontSize: 8),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Image.asset(
                                  "assets/Manaswi/hair1.png",
                                  width: 120,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 180,
                          width: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: const LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color.fromARGB(255, 210, 231, 118),
                                  Color.fromARGB(255, 91, 105, 27),
                                ]),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 30,
                                      ),
                                     const  Text(
                                        "Restore Your Power, Reclaim Your Calm",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                     const  Text(
                                        "Spa & Facial",
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      const SizedBox(width: 20),
                                      Container(
                                        height: 25,
                                        width: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Navigator.of(context).push(
                                                MaterialPageRoute(
                                                    builder: (context) {
                                              return const Menspa();
                                            }));
                                          },
                                          child: const Text(
                                            "Book Now",
                                            style: TextStyle(fontSize: 8),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Image.asset(
                                  "assets/Manaswi/menspa.png",
                                  width: 150,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   const  Text(
                      "Women Services",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return const Facial();
                            }));
                          },
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 80,
                                  width: 90,
                                  child: Image.asset(
                                    "assets/Manaswi/facial1.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              // SizedBox(
                              //   height: 90,
                              //   width: 90,
                              //   child: Image.asset("assets/Images/facial1.jpg"),
                              // ),
                              const Text(
                                "Waxing &Facial",
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return const Hair();
                            }));
                          },
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 80,
                                  width: 90,
                                  child: Image.asset(
                                    "assets/Manaswi/hairsalon.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const Text(
                                "Haircut",
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return const Spa();
                            }));
                          },
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 80,
                                  width: 90,
                                  child: Image.asset(
                                    "assets/Manaswi/womenspa.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const Text(
                                "Spa & Manicure",
                                style: TextStyle(
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                   const  Text(
                      " Mens Services",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return const  Menfacial();
                            }));
                          },
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 80,
                                  width: 90,
                                  child: Image.asset(
                                    "assets/Manaswi/menfacial.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              // Container(
                              //   height: 90,
                              //   width: 90,
                              //   child: Image.asset("assets/Images/menfacial.jpg"),
                              // ),
                              const Text(
                                "Facial & Cleanup",
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return const Beard();
                            }));
                          },
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 80,
                                  width: 90,
                                  child: Image.asset(
                                    "assets/Manaswi/beard.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              // SizedBox(
                              //   height: 90,
                              //   width: 100,
                              //   child: Image.asset("assets/Images/beard.jpg"),
                              // ),
                              const Text(
                                "hair & Beard",
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return const Menspa();
                            }));
                          },
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 80,
                                  width: 90,
                                  child: Image.asset(
                                    "assets/Manaswi/men2spa.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              // SizedBox(
                              //   height: 90,
                              //   width: 90,
                              //   child: Image.asset("assets/Images/men2spa.jpg"),
                              // ),
                              const Text(
                                "Men Spa",
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
               const  Text(
                  "Most Booked Services",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 20,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: GestureDetector(
                          onTap: () {},
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: SizedBox(
                                  height: 200,
                                  width: 300,
                                  child: Image.asset(
                                    "assets/Manaswi/manicure.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const Text(
                                "Manicure ",
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {},
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 200,
                                  width: 300,
                                  child: Image.asset(
                                    "assets/Manaswi/cleanup.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const Text(
                                "Cleanup&Facial ",
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: GestureDetector(
                          onTap: () {},
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 200,
                                  width: 300,
                                  child: Image.asset(
                                    "assets/Manaswi/waxing.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const Text(
                                "Hand/Leg Waxing",
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: GestureDetector(
                          onTap: () {},
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 200,
                                  width: 300,
                                  child: Image.asset(
                                    "assets/Manaswi/threading.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const Text(
                                "Threading ",
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: GestureDetector(
                          onTap: () {},
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  height: 200,
                                  width: 300,
                                  child: Image.asset(
                                    "assets/Manaswi/hair.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const Text(
                                "Haircut & Beard",
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
               const  Text("We use top brands in single-use packs!",
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  height: 360,
                  width: 450,
                  color: Colors.white54,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 100,
                            width: 100,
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
                            child: Image.asset("assets/Manaswi/o3+.png"),
                          ),
                          Container(
                            height: 100,
                            width: 100,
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
                            child: Image.asset("assets/Manaswi/Lorial.png"),
                          ),
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.6),
                                    offset: const Offset(10, 10),
                                    blurRadius: 10),
                              ],
                            ),
                            child: Image.asset("assets/Manaswi/lotus.png"),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 100,
                            width: 100,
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
                            child: Image.asset("assets/Manaswi/Oriflame.png"),
                          ),
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.4),
                                    offset: const Offset(8, 8),
                                    blurRadius: 10),
                              ],
                            ),
                            child: Image.asset("assets/Manaswi/RICA.png"),
                          ),
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.6),
                                    offset: const Offset(10, 10),
                                    blurRadius: 10),
                              ],
                            ),
                            child: Image.asset("assets/Manaswi/Maybellin.png"),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Text(
                  "Special Offers",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Container(
                              height: 300,
                              width: 250,
                              color: Colors.white70,
                              child: Column(
                                children: [
                                  AppBar(
                                    title: const Text("Diwali Special Offers",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 15)),
                                    backgroundColor:
                                        const Color.fromARGB(255, 2, 26, 46),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Waxing: ",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: 50,
                                        width: 187,
                                        child: Text(
                                          "Full Leg,Underarms,Full Hand",
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Facial: ",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: 50,
                                        width: 187,
                                        child: Text(
                                          "CleanUp(O3+), Threading, Upperlips",
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Makeup",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: 50,
                                        width: 187,
                                        child: Text(
                                          "Haircut,Hairdresser ,Hair Blowdry ",
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  GestureDetector(
                                      onTap: () {},
                                      child: ElevatedButton(
                                          onPressed: () {},
                                          child: const Text(
                                            "Book Now",
                                            style:
                                                TextStyle(color: Colors.black),
                                          ))),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Container(
                              height: 300,
                              width: 250,
                              color: Colors.white70,
                              child: Column(
                                children: [
                                  AppBar(
                                    title: const Text("Diwali Special Offers",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 15)),
                                    backgroundColor:
                                        const Color.fromARGB(255, 2, 26, 46),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Waxing: ",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: 50,
                                        width: 187,
                                        child: Text(
                                          "Full Leg,Underarms,Full Hand",
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Facial: ",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: 50,
                                        width: 187,
                                        child: Text(
                                          "CleanUp(O3+), Threading, Upperlips",
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Makeup",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: 50,
                                        width: 187,
                                        child: Text(
                                          "Haircut,Hairdresser ,Hair Blowdry ",
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ),
                                    ],
                                  ),
                                  //  SizedBox(height: 20),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  GestureDetector(
                                      onTap: () {},
                                      child: ElevatedButton(
                                          onPressed: () {},
                                          child: const Text(
                                            "Book Now",
                                            style:
                                                TextStyle(color: Colors.black),
                                          ))),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            height: 300,
                            width: 250,
                            color: Colors.white70,
                            child: Column(
                              children: [
                                AppBar(
                                  title: const Text("Diwali Special Offers",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 15)),
                                  backgroundColor:
                                      const Color.fromARGB(255, 2, 26, 46),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Waxing: ",
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(
                                      height: 50,
                                      width: 187,
                                      child: Text(
                                        "Full Leg,Underarms,Full Hand",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                  ],
                                ),
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Facial: ",
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(
                                      height: 50,
                                      width: 187,
                                      child: Text(
                                        "CleanUp(O3+), Threading, Upperlips",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                  ],
                                ),
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Makeup",
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(
                                      height: 50,
                                      width: 187,
                                      child: Text(
                                        "Haircut,Hairdresser ,Hair Blowdry ",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                  ],
                                ),
                                //  SizedBox(height: 20),
                                const SizedBox(
                                  height: 20,
                                ),
                                GestureDetector(
                                    onTap: () {},
                                    child: ElevatedButton(
                                        onPressed: () {},
                                        child: const Text(
                                          "Book Now",
                                          style: TextStyle(color: Colors.black),
                                        ))),
                              ],
                            ),
                          ),
                        ],
                      )),
                ),
              ],
            ),
          ],
        ));
  }
}
