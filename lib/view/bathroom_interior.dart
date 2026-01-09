

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:urban_assist/model/project_model.dart';

class BathroomInterior extends StatefulWidget{
  
  @override
  State<BathroomInterior> createState() => _BathroomInteriorState();
}

class _BathroomInteriorState extends State<BathroomInterior>{
  List<ProjectModel> itemCards = [
    ProjectModel(
      itemImage: "assets/category_page_images/bathroom_category_1.jpg",
      itemTitle:
          "  Modern Minimalist Bathroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A sleek and clutter-free design that prioritizes functionality and aesthetics. This bathroom features clean lines, floating vanities, and frameless glass shower enclosures for a contemporary look. A monochromatic color scheme, often in shades of white, black, or gray, ensures timeless elegance. Integrated storage solutions, minimalist fixtures, and subtle accents, such as matte black hardware, add sophistication without overwhelming the space.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/category_page_images/bathroom_category_2.jpg",
      itemTitle: "Coastal Bliss Bathroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          " A high-tech design blending modern aesthetics with advanced functionality. Smart mirrors with built-in lighting and touch controls, motion-sensor faucets, and programmable showers elevate convenience. The design incorporates sleek surfaces, wall-mounted vanities, and minimalist fixtures. LED lighting and integrated storage keep the space bright and organized, while a neutral or metallic palette ensures a cutting-edge look.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/bathroom_category_3.jpg",
      itemTitle: "Contemporary Smart Bathroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "Achieve a sense of balance and peace with a master bedroom inspired by Zen principles. Clean, simple lines and uncluttered spaces create a meditative environment. Natural materials like bamboo, stone, and wood, paired with earthy tones like sage green and warm browns, bring the outdoors inside. Floor cushions, low-profile furniture, and soft lighting complete this harmonious design.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/bathroom_category_3.jpg",
      itemTitle: "Monochromatic Elegance Bathroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          " A sophisticated and cohesive design featuring a single dominant color, such as white, black, or gray. Different textures and finishes, like glossy tiles, matte fixtures, and soft textiles, add depth and visual interest. Frameless mirrors, sleek cabinetry, and geometric patterns ensure a modern and stylish aesthetic. Subtle metallic accents or pops of greenery break the monotony, creating a balanced and harmonious space.",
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
