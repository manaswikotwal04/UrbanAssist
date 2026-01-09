import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:urban_assist/model/project_model.dart';

class BalconyInterior extends StatefulWidget {
  @override
  State<BalconyInterior> createState() => _BalconyInteriorState();
}

class _BalconyInteriorState extends State<BalconyInterior> {
  List<ProjectModel> itemCards = [
    ProjectModel(
      itemImage: "assets/category_page_images/balcony_category_1.jpeg",
      itemTitle:
          "  Modern Master Bedroom Design with King Bed and Pastel Tones",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "Target dark spots & uneven skin tone for radiant & glowy skin",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/category_page_images/b.webp",
      itemTitle: "Tranquil Escape Master Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "A serene oasis designed for ultimate relaxation. Soft, neutral tones like beige, ivory, and gray create a calming atmosphere, while plush textiles, such as layered duvets and throw blankets, add a cozy touch. Ambient lighting with bedside lamps and dimmers enhances the tranquil mood, making this master bedroom a perfect retreat from the hustle of daily life.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/category_page_images/balcony_category_2.jpg",
      itemTitle: "Modern Zen Master Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          "Achieve a sense of balance and peace with a master bedroom inspired by Zen principles. Clean, simple lines and uncluttered spaces create a meditative environment. Natural materials like bamboo, stone, and wood, paired with earthy tones like sage green and warm browns, bring the outdoors inside. Floor cushions, low-profile furniture, and soft lighting complete this harmonious design.",
      time: DateTime.now(),
    ),
    ProjectModel(
      itemImage: "assets/category_page_images/balcony_category_2.jpg",
      itemTitle: "Rustic Retreat Bedroom",
      itemPrice: "",
      itemEstTime: "",
      itemDiscription:
          " A cozy and inviting space that embraces natural charm. This design features reclaimed wood furniture, distressed finishes, and vintage-inspired decor. Layered knit blankets, soft linen bedding, and earthy tones like terracotta and olive green add warmth to the room. Subtle details like woven baskets, lantern-style lighting, and a stone accent wall make this bedroom a perfect countryside-inspired escape.",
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
