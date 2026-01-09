import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import "package:google_fonts/google_fonts.dart";
import "./master_bedroom_interior.dart";
import "./balcony_interior.dart";
import "./bathroom_interior.dart";
import "./bedroom_interior.dart";
import "./kitchen_interior.dart";
import "./livingroom_interior.dart";

class DecorHPage extends StatefulWidget {
  const DecorHPage({super.key});

  @override
  State<DecorHPage> createState() => _DecorHPageState();
}

class _DecorHPageState extends State<DecorHPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          //  leading:const Icon(Icons.search),

          actions: [
            const SizedBox(
              width: 10,
            ),
            const Icon(Icons.search),
            const SizedBox(
              width: 10,
            ),
            Container(
              width: 330,
              child: const Text(
                "Search",
                style: TextStyle(color: Colors.grey),
              ),
            )
          ]),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Container(
                        height: 200,
                        width: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: const LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color.fromARGB(209, 142, 25, 66),
                                Color.fromARGB(255, 174, 115, 149),
                              ]),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    Text(
                                      "Art of decor elevates every space.",
                                      style: GoogleFonts.roboto(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white),
                                    ),
                                    const SizedBox(height: 8,),
                                    Text(
                                      "Home Interior",
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 10,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 30,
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
                                          // Navigator.of(context).push(
                                          //     MaterialPageRoute(
                                          //         builder: (context) {
                                          //   return const Facial();
                                          // }));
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
                              ClipRRect(
                                borderRadius: BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15)),
                                child: Image.asset(
                                  "assets/Images/banner_1.jpg",
                                  width: 126.5,
                                  height:200,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        height: 200,
                        width: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: const LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color.fromARGB(255, 6, 87, 90),
                                Color.fromARGB(255, 166, 229, 215),
                              ]),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    Text(
                                      "The right color, a serene refresh ",
                                      style: GoogleFonts.roboto(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white),
                                    ),
                                    const SizedBox(height: 8,),
                                    Text(
                                      "Painting Services",
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 10,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 30,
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
                                          // Navigator.of(context).push(
                                          //     MaterialPageRoute(
                                          //         builder: (context) {
                                          //   return const Facial();
                                          // }));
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
                              ClipRRect(
                                borderRadius: BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15)),
                                child: Image.asset(
                                  "assets/Images/banner_3.jpg",
                                  width: 127,
                                  height:200,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        height: 200,
                        width: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: const LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color.fromARGB(255, 31, 95, 33),
                                Color.fromARGB(255, 118, 160, 119),
                              ]),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    Text(
                                      "Leafy friends, endless elegance.",
                                      style: GoogleFonts.roboto(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white),
                                    ),
                                    const SizedBox(height: 8,),
                                    Text(
                                      "Balcony Renovation",
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 10,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 30,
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
                                          // Navigator.of(context).push(
                                          //     MaterialPageRoute(
                                          //         builder: (context) {
                                          //   return const Facial();
                                          // }));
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
                              ClipRRect(
                                borderRadius: BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15)),
                                child: Image.asset(
                                  "assets/Images/banner_7.jpg",
                                  width: 127,
                                  height:200,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        height: 200,
                        width: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: const LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color.fromARGB(255, 49, 37, 33),
                                Color.fromARGB(255, 194, 150, 134),
                              ]),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    Text(
                                      "Create beauty through design",
                                      style: GoogleFonts.roboto(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white),
                                    ),
                                    const SizedBox(height: 8,),
                                    Text(
                                      "Home Interior",
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 10,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 30,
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
                                          // Navigator.of(context).push(
                                          //     MaterialPageRoute(
                                          //         builder: (context) {
                                          //   return const Facial();
                                          // }));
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
                              ClipRRect(
                                borderRadius: BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15)),
                                child: Image.asset(
                                  "assets/Images/banner_4.jpg",
                                  width: 124,
                                  height:200,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        height: 200,
                        width: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: const LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color.fromARGB(255, 7, 50, 75),
                                Color.fromARGB(255, 38, 86, 138),
                              ]),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    Text(
                                      "A renovated home, a refreshed soul",
                                      style: GoogleFonts.roboto(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white),
                                    ),
                                    const SizedBox(height: 8,),
                                    Text(
                                      "Home Renovation",
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 10,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 30,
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
                                          // Navigator.of(context).push(
                                          //     MaterialPageRoute(
                                          //         builder: (context) {
                                          //   return const Facial();
                                          // }));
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
                              ClipRRect(
                                borderRadius: BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15)),
                                child: Image.asset(
                                  "assets/Images/banner_6.jpg",
                                  width: 112,
                                  height:200,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Text(
                  "Home Interiors",
                  style: GoogleFonts.capriola(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ///CONTAINER1
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return MasterBedroomInterior();
                            }));
                          },
                          child: Container(
                            width: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color.fromARGB(255, 243, 231, 215),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: SizedBox(
                                    height: 100,
                                    width: 150,
                                    child: Image.asset(
                                      "assets/Images/masterbedroom_interior.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Master",
                                        style: GoogleFonts.quando(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w300),
                                      ),
                                      Text(
                                        "Bedroom",
                                        style: GoogleFonts.quando(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w300),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),

                      ///CONTAINER 2
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return KitchenInterior();
                            }));
                          },
                          child: Container(
                            width: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color.fromARGB(255, 243, 231, 215),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: SizedBox(
                                    height: 100,
                                    width: 150,
                                    child: Image.asset(
                                      "assets/Images/kitchen_interior.jpeg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "Kitchen",
                                    style: GoogleFonts.quando(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w300),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),

                      ///CONTAINER 3
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return BalconyInterior();
                            }));
                          },
                          child: Container(
                            width: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color.fromARGB(255, 243, 231, 215),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: SizedBox(
                                    height: 100,
                                    width: 150,
                                    child: Image.asset(
                                      "assets/Images/balcony_interior.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "Balcony",
                                    style: GoogleFonts.quando(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w300),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      const SizedBox(
                        width: 30,
                      ),

                      ///CONTAINER4
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return BathroomInterior();
                            }));
                          },
                          child: Container(
                            width: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color.fromARGB(255, 243, 231, 215),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: SizedBox(
                                    height: 100,
                                    width: 150,
                                    child: Image.asset(
                                      "assets/Images/bathroom_interior.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "Bathroom",
                                    style: GoogleFonts.quando(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w300),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),

                      ///CONTAINER 5
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return BedroomInterior();
                            }));
                          },
                          child: Container(
                            width: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color.fromARGB(255, 243, 231, 215),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: SizedBox(
                                    height: 100,
                                    width: 150,
                                    child: Image.asset(
                                      "assets/Images/bedroom_interior.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "Bedroom",
                                    style: GoogleFonts.quando(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w300),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),

                      ///CONTAINER 6
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return LivingroomInterior();
                            }));
                          },
                          child: Container(
                            width: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color.fromARGB(255, 243, 231, 215),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: SizedBox(
                                    height: 100,
                                    width: 150,
                                    child: Image.asset(
                                      "assets/Images/living_interior.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Living",
                                        style: GoogleFonts.quando(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w300),
                                      ),
                                      Text(
                                        "room",
                                        style: GoogleFonts.quando(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w300),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            "  Home Renovation",
            style: GoogleFonts.capriola(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Container(
                      height: 170,
                      width: 120,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color.fromARGB(255, 189, 222, 190)),
                      child: Column(
                        //mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              height: 100,
                              width: 150,
                              child: Image.asset(
                                "assets/Images/wall_panelling1.webp",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              "Wall Panneling",
                              style: GoogleFonts.quando(
                                  fontSize: 13, fontWeight: FontWeight.w300),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  ////CONTAINER 2

                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      height: 170,
                      width: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.brown[100],
                      ),
                      child: Column(
                        //mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              height: 100,
                              width: 150,
                              child: Image.asset(
                                "assets/Images/kitchen_renovation2.jpeg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              "Kitchen Renovation",
                              style: GoogleFonts.quando(
                                  fontSize: 13, fontWeight: FontWeight.w300),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  ///CONTAINER 3

                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      height: 170,
                      width: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.grey[300],
                      ),
                      child: Column(
                        //mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              height: 100,
                              width: 150,
                              child: Image.asset(
                                "assets/Images/living_renovation.jpeg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              "Living room Renovation",
                              style: GoogleFonts.quando(
                                  fontSize: 13, fontWeight: FontWeight.w300),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  ////CONTAINER 4

                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      height: 170,
                      width: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.brown[200],
                      ),
                      child: Column(
                        //mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              height: 100,
                              width: 150,
                              child: Image.asset(
                                "assets/Images/bathroom_renovation3.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              "Bathroom Renovation",
                              style: GoogleFonts.quando(
                                  fontSize: 13, fontWeight: FontWeight.w300),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  ///CONTAINER 5

                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      height: 170,
                      width: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color.fromARGB(255, 176, 163, 142),
                      ),
                      child: Column(
                        //mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              height: 100,
                              width: 150,
                              child: Image.asset(
                                "assets/Images/balcony_renovation.jpeg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              "Balcony Renovation",
                              style: GoogleFonts.quando(
                                  fontSize: 13, fontWeight: FontWeight.w300),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              )),
          const SizedBox(
            height: 15,
          ),
          Text(
            "   Home Painting",
            style:
                GoogleFonts.capriola(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                    height: 180,
                    width: 110,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                            color: Color.fromARGB(255, 174, 158, 103))),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              height: 105,
                              width: 105,
                              child: Image.asset(
                                "assets/Images/interior_painting.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Interior Painting",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.mcLaren(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color.fromARGB(255, 174, 158, 103),
                          ),
                        )
                      ],
                    )),

                ///CONTAINER 2

                Container(
                    height: 180,
                    width: 110,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                            color: Color.fromARGB(255, 105, 157, 71))),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              height: 105,
                              width: 105,
                              child: Image.asset(
                                "assets/Images/exterior_painting._bannerjpg.webp",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Exterior Painting",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.mcLaren(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color.fromARGB(255, 105, 157, 71),
                          ),
                        )
                      ],
                    )),

                ////CONTAINER 3

                Container(
                    height: 180,
                    width: 110,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                            color: Color.fromARGB(255, 126, 178, 224))),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              height: 105,
                              width: 105,
                              child: Image.asset(
                                "assets/Images/water_proffing.webp",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Water Proofing",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.mcLaren(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color.fromARGB(255, 126, 178, 224),
                          ),
                        )
                      ],
                    )),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            "   Your vision is our command",
            style:
                GoogleFonts.capriola(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          Padding(
            padding: const EdgeInsets.all(30),
            child: ClipRRect(
              // borderRadius: BorderRadius.circular(15),
              child: SizedBox(
                height: 320,
                width: 320,
                child: Image.asset(
                  "assets/Images/compare3.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            "   Your renovation journey",
            style:
                GoogleFonts.capriola(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          Padding(
              padding: const EdgeInsets.all(12),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                        height: 450,
                        width: 350,
                        decoration: const BoxDecoration(
                            gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color.fromARGB(255, 248, 235, 198),
                                  Color.fromARGB(255, 136, 121, 76)
                                ]),
                            boxShadow: [
                              BoxShadow(
                                color: Color.fromARGB(255, 248, 235, 198),
                                spreadRadius: 5,
                                blurRadius: 7,
                              )
                            ])),
                  ),
                  Padding(
                    padding: EdgeInsets.all(30),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            const Icon(
                              Icons.looks_one_rounded,
                              color: Color.fromARGB(255, 180, 161, 105),
                              size: 25,
                            ),
                            Container(
                              height: 70,
                              width: 0.8,
                              color: const Color.fromARGB(255, 135, 121, 79),
                            ),
                            const Icon(
                              Icons.looks_two_rounded,
                              color: Color.fromARGB(255, 152, 138, 91),
                              size: 25,
                            ),
                            Container(
                              height: 70,
                              width: 0.8,
                              color: const Color.fromARGB(255, 135, 121, 79),
                            ),
                            const Icon(
                              Icons.looks_3_rounded,
                              color: Color.fromARGB(255, 120, 108, 70),
                              size: 25,
                            ),
                            Container(
                              height: 70,
                              width: 0.8,
                              color: const Color.fromARGB(255, 135, 121, 79),
                            ),
                            const Icon(
                              Icons.looks_4_rounded,
                              color: Color.fromARGB(255, 103, 93, 61),
                              size: 25,
                            ),
                            Container(
                              height: 70,
                              width: 0.8,
                              color: const Color.fromARGB(255, 135, 121, 79),
                            ),
                            const Icon(
                              Icons.looks_5_rounded,
                              color: Color.fromARGB(255, 74, 67, 44),
                              size: 25,
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 40,
                        ),
                        Column(
                          children: [
                            Container(
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_month_outlined,
                                    color: Color.fromARGB(255, 180, 161, 105),
                                    size: 35,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        "Appointment",
                                        style: GoogleFonts.headlandOne(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: const Color.fromARGB(
                                              255, 180, 161, 105),
                                        ),
                                      ),
                                      Text(
                                        "Book Free Inspection",
                                        style: GoogleFonts.lifeSavers(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: const Color.fromARGB(
                                              255, 180, 161, 105),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 45,
                            ),
                            Container(
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.edit_calendar_outlined,
                                    color: Color.fromARGB(255, 152, 138, 91),
                                    size: 35,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        "Inspection",
                                        style: GoogleFonts.headlandOne(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: const Color.fromARGB(
                                              255, 152, 138, 91),
                                        ),
                                      ),
                                      Text(
                                        "Site Visit by Expert",
                                        style: GoogleFonts.lifeSavers(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: const Color.fromARGB(
                                              255, 152, 138, 91),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 55,
                            ),
                            Container(
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.calculate_outlined,
                                    color: Color.fromARGB(255, 120, 108, 70),
                                    size: 35,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        "Estimate",
                                        style: GoogleFonts.headlandOne(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: const Color.fromARGB(
                                              255, 120, 108, 70),
                                        ),
                                      ),
                                      Text(
                                        "Get Detailed Quote",
                                        style: GoogleFonts.lifeSavers(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: const Color.fromARGB(
                                              255, 120, 108, 70),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 60,
                            ),
                            Container(
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.check_box_outlined,
                                    color: Color.fromARGB(255, 103, 93, 61),
                                    size: 35,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        "Booking Confirmation",
                                        style: GoogleFonts.headlandOne(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: const Color.fromARGB(
                                              255, 103, 93, 61),
                                        ),
                                      ),
                                      Text(
                                        "Pay Token Amount",
                                        style: GoogleFonts.lifeSavers(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: const Color.fromARGB(
                                              255, 103, 93, 61),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                            Container(
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.lightbulb_outlined,
                                    color: Color.fromARGB(255, 74, 67, 44),
                                    size: 35,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        "Work Starts!",
                                        style: GoogleFonts.headlandOne(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: const Color.fromARGB(
                                              255, 74, 67, 44),
                                        ),
                                      ),
                                      Text(
                                        "Execution by dedicated team",
                                        style: GoogleFonts.lifeSavers(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: const Color.fromARGB(
                                              255, 74, 67, 44),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              )),
          Text(
            "   Our Recent Projects",
            style:
                GoogleFonts.capriola(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(30),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          height: 320,
                          width: 320,
                          child: Image.asset(
                            "assets/Images/renovation1.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 180, 0, 50),
                        child: Container(
                          height: 100,
                          width: 200,
                          decoration: const BoxDecoration(
                            color: Color.fromRGBO(0, 0, 0, 0.5),
                          ),
                          child: Expanded(
                            child: Text(
                              "Transform your space, transform your life.",
                              style: GoogleFonts.galindo(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(30),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          height: 320,
                          width: 320,
                          child: Image.asset(
                            "assets/Images/our_projects.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 220, 0, 50),
                        child: Container(
                          height: 60,
                          width: 200,
                          decoration: const BoxDecoration(
                            color: Color.fromRGBO(255, 255, 255, 0.5),
                          ),
                          child: Expanded(
                            child: Text(
                              "Small changes, big transformations.",
                              style: GoogleFonts.galindo(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(30),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          height: 320,
                          width: 320,
                          child: Image.asset(
                            "assets/Images/compare2.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 220, 0, 50),
                        child: Container(
                          height: 60,
                          width: 200,
                          decoration: const BoxDecoration(
                            color: Color.fromRGBO(0, 0, 0, 0.5),
                          ),
                          child: Expanded(
                            child: Text(
                              "A refreshed home, a refreshed mind.",
                              style: GoogleFonts.galindo(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(30),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          height: 320,
                          width: 320,
                          child: Image.asset(
                            "assets/Images/compare_1.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 200, 0, 50),
                        child: Container(
                          height: 90,
                          width: 200,
                          decoration: const BoxDecoration(
                            color: Color.fromRGBO(255, 255, 255, 0.5),
                          ),
                          child: Expanded(
                            child: Text(
                              "Design the home you’ll never want to leave.",
                              style: GoogleFonts.galindo(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
