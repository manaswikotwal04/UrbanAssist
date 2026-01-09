

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:urban_assist/model/project_model.dart';

class KitchenInterior extends StatefulWidget{
  
  @override
  State<KitchenInterior> createState() => _KitchenInteriorState();
}

class _KitchenInteriorState extends State<KitchenInterior>{
  List<ProjectModel> itemCards = [
    ProjectModel(
      itemImage: "assets/category_page_images/kichen_category_1.jpg",
      itemTitle:
          "  Contemporary Smart Kitchen",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A nostalgic yet functional kitchen with vintage-inspired elements. Features like retro appliances, checkered flooring, and decorative moldings bring old-world charm. Pastel colors, such as mint green, baby blue, or soft yellow, add a cheerful vibe. Open shelving with vintage jars, patterned tiles, and antique-style lighting complete this delightful blend of nostalgia and practicality.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/category_page_images/kitchen_category_1.webp",
      itemTitle: " Luxurious Chef’s Kitchen",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          " A high-end kitchen designed for culinary enthusiasts and entertainers. Top-of-the-line appliances, such as double ovens, built-in refrigerators, and induction cooktops, enhance functionality. Granite or marble countertops, custom cabinetry, and statement lighting like chandeliers or pendant lights exude luxury. A large island with seating provides ample prep space and serves as a hub for social gatherings. The rich, elegant color palette ties the room together.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/kitchen_category_2.webp",
      itemTitle: "Modern Minimalist Kitchen",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A sleek and functional design that embodies simplicity and efficiency. This kitchen features clean lines, handleless cabinetry, and a neutral color palette dominated by whites, grays, or blacks. High-quality materials like quartz countertops, stainless steel appliances, and glossy finishes create a sophisticated look. Subtle lighting, such as under-cabinet LEDs, enhances the space while maintaining the minimalist aesthetic. The open layout ensures a clutter-free and spacious feel.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/kitchen_category_2.webp",
      itemTitle: "Timeless Traditional Kitchen",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "  A classic kitchen design with an emphasis on elegance and comfort. Rich wood cabinetry, ornate moldings, and granite countertops create a warm, timeless feel. Neutral tones like cream, beige, or soft gray are accented with traditional hardware in brushed nickel or bronze. Features like a large island, custom range hood, and decorative lighting, such as chandeliers, complete the sophisticated and welcoming atmosphere.",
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
