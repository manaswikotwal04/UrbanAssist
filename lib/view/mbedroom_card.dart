import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class MasterBedroomCard extends StatefulWidget {
  const MasterBedroomCard({super.key});

  @override
  State<MasterBedroomCard> createState() => _MasterBedroomCardState();
}

class _MasterBedroomCardState extends State<MasterBedroomCard> {
  void showBottomSheet() {
    showModalBottomSheet(
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.0),
            topRight: Radius.circular(30.0),
          ),
        ),
        isDismissible: true,
        context: context,
        builder: (context) {
          return Padding(
            padding: EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "Meet the Designer ",
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      height: 25,
                    ),
                    SizedBox(
                      height: 40,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Name",
                          hintStyle: GoogleFonts.headlandOne(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    SizedBox(
                      height: 40,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Mobile No",
                          hintStyle: GoogleFonts.headlandOne(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    SizedBox(
                      height: 40,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Email",
                          hintStyle: GoogleFonts.headlandOne(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    SizedBox(
                      height: 40,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Choose city",
                          hintStyle: GoogleFonts.headlandOne(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey),
                          suffixIcon:
                              const Icon(Icons.keyboard_arrow_down_rounded),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    SizedBox(
                      height: 40,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "I'm Interested in ",
                          hintStyle: GoogleFonts.headlandOne(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey),
                          suffixIcon: IconButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return  AlertDialog(
                                    title: const Text("I'm Interested in "),
                                    content:  Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Row(
                                          children: [
                                            Text("Home Interior"),
                                            Spacer(),
                                            Icon(Icons.circle_outlined)
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(0, 5, 0,5),
                                          child: Container(
                                            height: 0.3,
                                            width:250,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const Row(
                                          children: [
                                            Text("Home Renovation"),
                                            Spacer(),
                                            Icon(Icons.circle_outlined)
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(0, 5, 0,5),
                                          child: Container(
                                            height: 0.3,
                                            width:250,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const Row(
                                          children: [
                                            Text("Home Painting"),
                                            Spacer(),
                                            Icon(Icons.circle_outlined)
                                          ],
                                        ),

                                      ],
                                    ),
                                    // content:const  Text(
                                    //     "This is a popup dialog triggered by an icon tap."),
                                    // actions: [
                                    //   TextButton(
                                    //     onPressed: () {
                                    //       Navigator.of(context)
                                    //           .pop(); // Close the dialog
                                    //     },
                                    //     child: const Text("Close"),
                                    //   ),
                                    // ],
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.keyboard_arrow_down_rounded),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 6, 39, 67),
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 50,
                          width: 350,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              backgroundColor:
                                  const Color.fromARGB(255, 6, 39, 67),
                            ),
                            onPressed: () {},
                            child: Text(
                              "Book free Consultation",
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Text(
                      "   Home | ",
                      style: GoogleFonts.enriqueta(
                          fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      "Home Decor | ",
                      style: GoogleFonts.enriqueta(
                          fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      "Interior Design Ideas | ",
                      style: GoogleFonts.enriqueta(
                          fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      "Master-Bedroom Design Ideas ",
                      style: GoogleFonts.enriqueta(
                          fontSize: 15, fontWeight: FontWeight.w600),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        height: 270,
                        width: 370,
                        child: Image.asset(
                          "assets/category_page_images/mbedroom_category_2.jpeg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(280, 20, 10, 200),
                      child: Row(
                        children: [
                          Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(7),
                              color: const Color.fromRGBO(255, 255, 255, 0.7),
                            ),
                            child: const Icon(Icons.favorite_border_rounded),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(7),
                              color: const Color.fromRGBO(255, 255, 255, 0.7),
                            ),
                            child: const Icon(Icons.share),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: SizedBox(
                  width: 350,
                  child: Text(
                    "Modern Master Bedroom Design with King Bed and Pastel Tones",
                    //overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.kreon(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  15,
                  0,
                  0,
                  0,
                ),
                child: SizedBox(
                  width: 350,
                  child: Text(
                    "The king-sized bed takes centre stage, layered with soft bedding and pillows in shades that match the earthy palette of the room. Behind the bed, fluted wall panels bring depth to the space without needing any additional decor. The soft curtains provide privacy and a muted atmosphere when required. Low-profile nightstands on either side of the bed hold minimalistic lamps, creating a balanced, organised look that avoids clutter. The spacious floor with a large rug adds a sense of openness, making the room feel inviting",
                    //overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.justify,
                    style: GoogleFonts.sortsMillGoudy(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromARGB(255, 78, 77, 77),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GestureDetector(
                onTap: () {
                  showBottomSheet();
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                  child: Container(
                    height: 50,
                    width: 360,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                        color: const Color.fromARGB(255, 6, 39, 67)),
                    child: Center(
                      child: Text(
                        "Get Quotation",
                        style: GoogleFonts.quando(
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                "  Related Designs",
                style: GoogleFonts.capriola(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SingleChildScrollView(
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Container(
                        height: 350,
                        width: 270,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          //mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: SizedBox(
                                height: 200,
                                width: 270,
                                child: Image.asset(
                                  "assets/Images/master-bedroom-1-1.jpg",
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                "Modern Master Bedroom Design with King Bed and Pastel Tones",
                                style: GoogleFonts.quando(
                                    fontSize: 13, fontWeight: FontWeight.w600),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12, 0, 0, 0),
                              child: Text(
                                "The king-sized bed takes centre stage, layered with soft bedding and pillows in shades that match the earthy ",
                                //overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.quando(
                                    fontSize: 13, fontWeight: FontWeight.w300),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
