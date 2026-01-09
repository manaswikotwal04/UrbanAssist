

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:urban_assist/model/project_model.dart';

class BedroomInterior extends StatefulWidget{
  
  @override
  State<BedroomInterior> createState() => _BedroomInteriorState();
}

class _BedroomInteriorState extends State<BedroomInterior>{
  List<ProjectModel> itemCards = [
    ProjectModel(
      itemImage: "assets/category_page_images/bedroom_category_1.jpg",
      itemTitle:
          "  Urban Contemporary Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A sleek and stylish space perfect for modern city living. This bedroom features a monochromatic or muted color palette, accented with bold pops of color or statement artwork. Clean lines and functional furniture, such as a platform bed and built-in storage solutions, maximize space. Metallic finishes, abstract decor, and smart lighting options, like LED strips, add a futuristic touch to this chic urban retreat.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/category_page_images/bedroom_category_2.jpg",
      itemTitle: "Scandinavian Cozy Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          " A minimalist yet warm design that embraces Scandinavian simplicity. Light wood finishes, white walls, and muted textiles create an airy, clutter-free environment. Functional furniture with clean lines, cozy wool blankets, and textured rugs add layers of comfort. Large windows or natural light are key elements, while subtle greenery and simple decor bring the room to life without overwhelming the space.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/bedroom_category_3.jpg",
      itemTitle: "Luxurious Master Suite",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "Experience ultimate comfort and elegance in a bedroom designed for indulgence. Rich color schemes like navy, emerald, or deep burgundy are paired with plush fabrics such as velvet or silk. A statement bed with an upholstered headboard, paired with matching nightstands, creates a cohesive look. Chandeliers or sconces provide soft lighting, while accents like gold decor, mirrors, and elegant drapery complete the luxurious feel.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/bedroom_category_3.jpg",
      itemTitle: "Rustic Charm Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "  A cozy and inviting space with a rustic aesthetic. This design highlights natural materials like reclaimed wood, wrought iron, and stone accents. Warm tones like deep browns, beige, and muted reds create a welcoming atmosphere. Elements such as a wooden bed frame, plaid or knit textiles, and lantern-style lighting add charm, while subtle greenery or vintage decor completes the look.",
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
