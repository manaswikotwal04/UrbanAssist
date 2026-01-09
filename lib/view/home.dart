import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:urban_assist/view/electrician.dart";
import "package:urban_assist/view/plumbing.dart";
import "cleaning.dart";
import "carpenter.dart";

class HomeServicePage extends StatefulWidget {
  const HomeServicePage({super.key});
  @override
  State createState() => _HomeServicePage();
}

class _HomeServicePage extends State<HomeServicePage> {
//int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Padding(
              padding: EdgeInsets.all(10),
              child: TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: "Search",
                  hintStyle: TextStyle(
                    fontSize: 12,
                  ),
                  border: OutlineInputBorder(),
                ),
              ))

          //leading: Icon(Icons.arrow_back, color: Colors.white),
          ),
      body: ListView(
        children: [
          const SizedBox(
            height: 10,
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("   Home Services",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                )),
          ),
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
                                  Color.fromARGB(255, 73, 71, 5),
                                  Color.fromARGB(255, 184, 183, 78),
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
                                      Text(
                                        "Trusted experts for all your home needs",
                                        style: GoogleFonts.roboto(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Text(
                                        "Electric Services",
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
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      bottomRight: Radius.circular(15)),
                                  child: Image.asset(
                                    "assets/Pranjal/electrician.jpg",
                                    width: 112,
                                    height: 200,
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
                                  Color.fromARGB(255, 111, 14, 32),
                                  Color.fromARGB(255, 143, 99, 99),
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
                                      Text(
                                        "Spotless homes, professional touch",
                                        style: GoogleFonts.roboto(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Text(
                                        "Home Cleaning",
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
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      bottomRight: Radius.circular(15)),
                                  child: Image.asset(
                                    "assets/Pranjal/cleaning2.jpg",
                                    width: 112,
                                    height: 200,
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
                                  Color.fromARGB(255, 134, 76, 5),
                                  Color.fromARGB(255, 150, 122, 97),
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
                                      Text(
                                        "No leak too small, no job too big",
                                        style: GoogleFonts.roboto(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Text(
                                        "Plumbing Services",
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
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      bottomRight: Radius.circular(15)),
                                  child: Image.asset(
                                    "assets/Pranjal/plumbing.jpg",
                                    width: 112,
                                    height: 200,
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
                                  Color.fromARGB(255, 4, 46, 104),
                                  Color.fromARGB(255, 101, 128, 164),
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
                                      Text(
                                        "Precise cleaning for your space",
                                        style: GoogleFonts.roboto(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Text(
                                        "Deep Home Cleaning",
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
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      bottomRight: Radius.circular(15)),
                                  child: Image.asset(
                                    "assets/Pranjal/cleaning.jpg",
                                    width: 112,
                                    height: 200,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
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
                                  Color.fromARGB(209, 45, 44, 45),
                                  Color.fromARGB(255, 196, 194, 196),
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
                                      Text(
                                        "Reliable carpentry services, built to last",
                                        style: GoogleFonts.roboto(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Text(
                                        "Carpentry Services",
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
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      bottomRight: Radius.circular(15)),
                                  child: Image.asset(
                                    "assets/Pranjal/carpentry.jpeg",
                                    width: 112,
                                    height: 200,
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
                    height: 10,
                  ),
                  const Text("   Which you like to do...",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      )),
                  /*
                  SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                             //Container 5
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                  height: 200,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color:
                                        const Color.fromARGB(220, 229, 242, 250),
                                  ),
                                  child: Column(children: [
                                    ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: SizedBox(
                                            height: 100,
                                            width: 150,
                                            child: Image.asset(
                                              "assets/carpenter_3.jpg",
                                            ))),
                                    const Padding(
                                        padding: EdgeInsets.all(5),
                                        child: Text(
                                          "Carpentery",
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color:
                                                Color.fromARGB(255, 63, 61, 61),
                                          ),
                                        ))
                                  ])),
                            ),
                          ]))
                          */
                ],
              )),

          
          // Services Section
          Padding(
            padding: const EdgeInsets.all(10),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return const Carpenter();
                    }));
                  },
                  child: _buildServiceCard(
                    title: "Carpenter",
            
                    imagePath:
                        'assets/Pranjal/carpenter_2.jpg', // Add your asset image
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return const Cleaning();
                    }));
                  },
                  child: _buildServiceCard(
                    title: "Deep Cleaning",
            
                    imagePath:
                        'assets/Pranjal/cleaning.jpg', // Add your asset image
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return const Plumbing();
                    }));
                  },
                  child: _buildServiceCard(
                    title: "Plumbing",
            
                    imagePath:
                        'assets/Pranjal/plumbing.jpg', // Add your asset image
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return const Electrician();
                    }));
                  },
                  child: _buildServiceCard(
                    title: "Electrician",
            
                    imagePath:
                        'assets/Pranjal/electricians.jpg', // Add your asset image
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 10,
          ),
          const Padding(
            padding: EdgeInsets.all(10.0),
            child: Text('   Carpentry',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                )),
          ),

          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/sofa.jpg.png', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                " Furniture Repair",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/door.jpg.png', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Door Repair",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/bed.jpg.png', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Bed Repair",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/cupboard.jpg.png', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Cupboard Repair",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    /*
                            //Container 1
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                  height: 270,
                                  width: 200,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color:
                                        const Color.fromARGB(220, 229, 242, 250),
                                  ),
                                  child: Column(children: [
                                    ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: SizedBox(
                                            height: 220,
                                            width: 200,
                                            child: Image.asset(
                                              "assets/C_L2.jpg",
                                              fit: BoxFit.cover,
                                            ))),
                                    const Padding(
                                        padding: EdgeInsets.all(10),
                                        child: Text(
                                          "Carpentery",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w900,
                                            color:
                                                Color.fromARGB(255, 63, 61, 61),
                                          ),
                                        ))
                                  ])),
                            ),


                            

                            //Container 4
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                  height: 270,
                                  width: 200,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color:
                                        const Color.fromARGB(220, 229, 242, 250),
                                  ),
                                  child: Column(children: [
                                    ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: SizedBox(
                                            height: 220,
                                            width: 200,
                                            child: Image.asset(
                                              "assets/cle_3.jpg",
                                              fit: BoxFit.cover,
                                            ))),
                                    const Padding(
                                        padding: EdgeInsets.all(10),
                                        child: Text(
                                          "cleaning",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w900,
                                            color:
                                                Color.fromARGB(255, 63, 61, 61),
                                          ),
                                        ))
                                  ])),
                            ),
                            */
                  ])),

          const Padding(
            padding: EdgeInsets.all(10.0),
            child: Text("   Home cleaning ",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                )),
          ),
          const SizedBox(
            height: 10,
          ),
          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/clean.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Sofa & Carpet cleaning",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/clean1.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Bathroom cleaning",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/clean2.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Roof Top Cleaning",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/clean3.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Kitchen cleaning",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                  ])),

          const SizedBox(
            height: 20,
          ),

          Row(children: [
            // First service container
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 5,
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Electric Appliances",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Column(
                            children: [
                              Image.asset(
                                'assets/Pranjal/micro.gif', // Replace with your asset path
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(height: 8),
                              const SizedBox(
                                height: 50,
                                width: 150,
                                child: Text(
                                  textAlign: TextAlign.center,
                                  "Microwave Repairing",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Column(
                            children: [
                              Image.asset(
                                'assets/Pranjal/fridge.gif', // Replace with your asset path
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(height: 8),
                              const SizedBox(
                                height: 50,
                                width: 150,
                                child: Text(
                                  textAlign: TextAlign.center,
                                  "Refrigarator Repairing",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Column(
                            children: [
                              Image.asset(
                                'assets/Pranjal/ac.gif', // Replace with your asset path
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(height: 8),
                              const SizedBox(
                                width: 150,
                                height: 50,
                                child: Text(
                                  textAlign: TextAlign.center,
                                  "AC Repairing",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Column(
                            children: [
                              Image.asset(
                                'assets/Pranjal/fan.gif', // Replace with your asset path
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(height: 8),
                              const SizedBox(
                                height: 50,
                                width: 150,
                                child: Text(
                                  textAlign: TextAlign.center,
                                  "Fan Repairing",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Column(
                            children: [
                              Image.asset(
                                'assets/Pranjal/laundry.gif', // Replace with your asset path
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(height: 8),
                              const SizedBox(
                                height: 50,
                                width: 150,
                                child: Text(
                                  textAlign: TextAlign.center,
                                  "Washing machine Repairing",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Column(
                            children: [
                              Image.asset(
                                'assets/Pranjal/tv.gif', // Replace with your asset path
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(height: 8),
                              const SizedBox(
                                height: 50,
                                width: 150,
                                child: Text(
                                  textAlign: TextAlign.center,
                                  "Television Repairing",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ]),

          const Padding(
            padding: EdgeInsets.all(10.0),
            child: Text("   Plumbing ",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                )),
          ),
          const SizedBox(
            height: 10,
          ),
          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/pl8.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Water Purifier Repairing",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/pl1.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Gyser Repairing",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/pl2.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Faucets & Taps Repairing",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/pl5.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Shower Repairing",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                )),
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/Pranjal/pl7.jpg', // Replace with your image
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 40,
                            width: 130,
                            child: Text(
                                textAlign: TextAlign.center,
                                "Basin & Sinks Repairing",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                          ),
                        ),
                      ]),
                    ),
                  ])),

          const SizedBox(
            height: 10,
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("   Our Teams",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                )),
          ),
          const SizedBox(
            height: 10,
          ),

          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // First
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(children: [
                        ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                                height: 400,
                                width: 300,
                                child: Image.asset("assets/Pranjal/car_2.jpg",
                                    fit: BoxFit.cover))),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 20,
                            right: 20,
                            top: 20,
                            bottom: 20,
                          ),
                          child: Stack(children: [
                            Container(
                                height: 350,
                                width: 250,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: const Color.fromRGBO(0, 0, 0, 0.3),
                                ),
                                child: const Column(
                                  children: [
                                    SizedBox(
                                      height: 20,
                                    ),
                                    Text("CARPENTERS TEAM :",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w900,
                                          color: Colors.white,
                                        )),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                          " Transform your space with expert carpentry !   with Skilled carpenters, quality materials, and on-time service.",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          )),
                                    ),
                                  ],
                                )),
                          ]),
                        ),
                      ]),
                    ),

                    // Second
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: SizedBox(
                              height: 400,
                              width: 300,
                              child: Image.asset("assets/Pranjal/cle_2.jpg",
                                  fit: BoxFit.cover)),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 20,
                            left: 20,
                            top: 20,
                            bottom: 20,
                          ),
                          child: Stack(children: [
                            Container(
                                height: 350,
                                width: 250,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: const Color.fromRGBO(0, 0, 0, 0.3),
                                ),
                                child: const Column(
                                  children: [
                                    SizedBox(
                                      height: 20,
                                    ),
                                    Text(" CLEANERS TEAM :  ",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.white)),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                        "Make your home sparkle with our professional cleaning Team ! ",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.cleaning_services,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ],
                                ))
                          ]),
                        ),
                      ]),
                    ),

                    // Third
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          child: SizedBox(
                              height: 400,
                              width: 300,
                              child: Image.asset("assets/Pranjal/CL_1.jpg",
                                  fit: BoxFit.cover)),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            right: 20,
                            left: 20,
                            top: 20,
                            bottom: 20,
                          ),
                          child: Stack(children: [
                            Container(
                                height: 350,
                                width: 250,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: const Color.fromRGBO(0, 0, 0, 0.3),
                                ),
                                child: const Column(
                                  children: [
                                    SizedBox(
                                      height: 20,
                                    ),
                                    Text(" PLUMBERS TEAM :  ",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white)),
                                    SizedBox(
                                      height: 20,
                                    ),
                                    Text(
                                        " Get quick and reliable plumbing solutions for your home  ! With our Expert plumbers, affordable rates, and prompt service.",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ))
                                  ],
                                )),
                          ]),
                        )
                      ]),
                    ),

                    //Fourth
                    Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Stack(children: [
                          ClipRRect(
                              borderRadius: BorderRadius.circular(25),
                              child: SizedBox(
                                  height: 400,
                                  width: 300,
                                  child: Image.asset("assets/Pranjal/P_L4.jpg",
                                      fit: BoxFit.cover))),
                          Padding(
                            padding: const EdgeInsets.only(
                              right: 20,
                              left: 20,
                              top: 20,
                              bottom: 20,
                            ),
                            child: Stack(children: [
                              Container(
                                  height: 350,
                                  width: 250,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    color: const Color.fromRGBO(0, 0, 0, 0.3),
                                  ),
                                  child: const Column(
                                    children: [
                                      SizedBox(height: 20),
                                      Text(" ELECTRICIANS TEAM :  ",
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white)),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Text(
                                          " Power up your home with our trusted electricians !  With Fast, skilled, and reliable service.",
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white))
                                    ],
                                  )),
                            ]),
                          )
                        ])),
                  ])),

          const SizedBox(
            height: 10,
          ),

          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("   Why Urban Assist....?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                )),
          ),

          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(children: [
              Container(
                height: 600,
                width: 500,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: const LinearGradient(colors: [
                      Color.fromARGB(255, 244, 230, 255),
                      Color.fromARGB(255, 253, 231, 252)
                    ])),
              ),
              const Padding(
                padding: EdgeInsets.all(11.0),
                child: Column(
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Text("Advantages of being with us...!",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                        )),
                    SizedBox(
                      height: 20,
                    ),
                    SizedBox(width: 5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.circle,
                              size: 8,
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text("Experienced Professionals :",
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.black,
                                  )),
                            ),
                            SizedBox(
                              width: 5,
                            )
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: SizedBox(
                            width: 300,
                            child: Text(
                              "Our team consists of highly skilled and certified experts who ensure top-quality service every time.",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.circle,
                              size: 8,
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text("One-Stop Solution :",
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.black,
                                  )),
                            ),
                            SizedBox(
                              width: 5,
                            )
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: SizedBox(
                            width: 300,
                            child: Text(
                              "Whether it’s carpentry, plumbing, electrical work, or cleaning, we’ve got all your home service needs covered under one roof.",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.circle,
                              size: 8,
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text("Quick and Reliable Services :",
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.black,
                                  )),
                            ),
                            SizedBox(
                              width: 5,
                            )
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: SizedBox(
                            width: 300,
                            child: Text(
                              "Enjoy fast response times and reliable solutions, so you can get back to what matters most.",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.circle,
                              size: 8,
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text("Affordable Pricing :",
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.black,
                                  )),
                            ),
                            SizedBox(
                              width: 5,
                            )
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: SizedBox(
                            width: 300,
                            child: Text(
                              "Get premium services at pocket-friendly prices without compromising on quality.",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.circle,
                              size: 8,
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text("High-Quality Materials :",
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.black,
                                  )),
                            ),
                            SizedBox(
                              width: 5,
                            )
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: SizedBox(
                            width: 300,
                            child: Text(
                              "We use only the best tools and materials to ensure long-lasting results.",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ]),
          ),

          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}

Widget _buildServiceCard({
  required String title,
  required String imagePath,
}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    elevation: 3,
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            height: 100,
            width: 100,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 5),
        ],
      ),
    ),
  );
}
