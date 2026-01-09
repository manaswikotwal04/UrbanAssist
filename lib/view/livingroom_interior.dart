

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:urban_assist/model/project_model.dart';

class LivingroomInterior extends StatefulWidget{
  
  @override
  State<LivingroomInterior> createState() => _LivingroomInteriorState();
}

class _LivingroomInteriorState extends State<LivingroomInterior>{
  List<ProjectModel> itemCards = [
    ProjectModel(
      itemImage: "assets/category_page_images/living_category_3.jpeg",
      itemTitle:
          "  Modern Elegance Living Room",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A sleek and sophisticated space designed for comfort and style. This living room features clean lines, a neutral color palette, and functional furniture with a modern edge. Plush sofas, glass coffee tables, and minimalistic decor create a polished look. Accent elements such as geometric rugs, metallic finishes, and statement lighting, like pendant chandeliers, bring a touch of glamour while maintaining the room's contemporary charm.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/category_page_images/living_category_2.jpeg",
      itemTitle: " Cozy Rustic Retreat Living Room",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          " A warm and inviting living room inspired by the natural beauty of rustic design. Wooden beams, stone accents, and a neutral color scheme create a grounded, earthy ambiance. Comfortable seating, layered with soft throws and textured pillows, enhances coziness. Details like woven baskets, lantern-style lighting, and a central fireplace make this the perfect space for relaxation and intimate gatherings.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/living_category_2.jpeg",
      itemTitle: "Luxe Glam Living Room",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A sophisticated space that combines comfort with opulence. Velvet seating in rich jewel tones like emerald or sapphire sets a dramatic tone, while gold or brass accents add a touch of luxury. Mirrored surfaces, crystal chandeliers, and high-end decor create a polished, high-fashion look. Soft rugs and layered lighting complete this luxurious design, making it ideal for entertaining guests in style.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage:  "assets/category_page_images/living_category_2.jpeg",
      itemTitle: "Vintage Glam Living Room",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "  A nostalgic yet luxurious living room that celebrates timeless elegance. Classic furniture with tufted details, ornate frames, and velvet fabrics set the stage. Crystal chandeliers, antique mirrors, and metallic accents bring a touch of Hollywood glam. Soft, muted color schemes like blush pink, cream, and gold keep the look refined, while vintage decor pieces add character and charm.",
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
