import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:urban_assist/model/project_model.dart';
import 'package:urban_assist/view/mbedroom_card.dart';

class MasterBedroomInterior extends StatefulWidget {
  @override
  State<MasterBedroomInterior> createState() => _MasterBedroomInteriorState();
}

class _MasterBedroomInteriorState extends State<MasterBedroomInterior> {
List<ProjectModel> itemCards = [
    ProjectModel(
      itemImage: "assets/category_page_images/mbedroom_category_2.jpeg",
      itemTitle:
          "  Modern Elegance Master Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A sleek and contemporary bedroom with clean lines, a neutral color palette, and minimalist furniture. Plush bedding, a statement headboard, and ambient lighting create a sophisticated yet cozy retreat.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/Images/masterbedroom_interior.jpg",
      itemTitle: " Luxe Glam Master Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          " A luxurious design with rich jewel tones, plush velvet seating, and shimmering metallic accents. Crystal chandeliers and mirrored surfaces add opulence to the space.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/mbedroom_category_4.jpeg",
      itemTitle: "Classic Elegance Master Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A timeless and sophisticated bedroom with tufted headboards, ornate furniture, and a soft color palette. Luxurious drapes and an elegant rug complete the refined look.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/mbedroom_category_4.jpeg",
      itemTitle: "Coastal Calm Master Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "  A light and airy bedroom inspired by seaside serenity. Soft blues, whites, and natural textures like rattan and linen evoke a tranquil, beachy atmosphere.",
      time: DateTime.now(),
    ),
    // ProjectModel(
    //   itemImage: "assets/Manaswi/legwax.jpeg",
    //   itemTitle: "Full leg Waxing",
    //   itemPrice: "500",
    //   itemEstTime: "Time :25min",
    //   itemDiscription:
    //       "Target dark spots & uneven skin tone for radiant & glowy skin",
    //   time: DateTime.now(),
    // ),
    // ProjectModel(
    //   itemImage: "assets/Manaswi/facewax.jpeg",
    //   itemTitle: "Face Wax Service",
    //   itemPrice: "150",
    //   itemEstTime: "Time :45min",
    //   itemDiscription:
    //       "Target dark spots & uneven skin tone for radiant & glowy skin",
    //   time: DateTime.now(),
    // )
  ];
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: itemCards.length,
        itemBuilder: (BuildContext context, int index) {
          return Column(
            children: [
              Container(
                height: 300,
                width: 360,
                decoration: BoxDecoration(
                    border:
                        Border.all(color: Color.fromARGB(255, 209, 209, 209)),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(228, 228, 228, 0.588),
                        spreadRadius: 5,
                        blurRadius: 7,
                      )
                    ],
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          height: 230,
                          width: 350,
                          child: Image.asset(
                            itemCards[index].itemImage,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            itemCards[index].itemTitle,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.headlandOne(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Spacer(),
                        Container(
                          height: 40,
                          width: 100,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(7),
                              color: Color.fromARGB(255, 6, 39, 67)),
                          child: Center(
                            child: Text(
                              "Get Quote",
                              style: GoogleFonts.headlandOne(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
