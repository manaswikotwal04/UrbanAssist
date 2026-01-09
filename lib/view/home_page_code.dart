import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:urban_assist/view/beauty.dart';
import 'package:urban_assist/view/cart_page_ui.dart';
import 'package:urban_assist/view/home.dart';
import 'package:urban_assist/view/urban_assist_decor.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _imagePaths = [
    'assets/HPage/giphy.gif',
    'assets/HPage/haircut_gif.gif',
    'assets/HPage/hpage_banner_1.gif',
  ];
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _switchImages();
  }

  void _switchImages() async {
    while (mounted) {
      // Ensure the loop runs only if the widget is still mounted
      for (int i = 0; i < _imagePaths.length; i++) {
        await Future.delayed(Duration(seconds: 3));
        if (mounted) {
          setState(() {
            _currentImageIndex = i;
          });
        }
      }
    }
  }

  PageController _pageController = PageController(viewportFraction: 0.8);

  Widget build(BuildContext context) {
    return Scaffold(
      //key: _scaffoldKey,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Drawer Header
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 40,
                    //width: 70,
                    child: Image.asset("assets/Images/logo.ico"),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    "Sayali Yelgandharwar",
                    style: GoogleFonts.cantoraOne(
                      color: const Color.fromARGB(255, 6, 39, 67),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Drawer items
            ListTile(
              leading: const Icon(
                Icons.event_note_outlined,
                color: Color.fromARGB(255, 6, 39, 67),
              ),
              title: const Text(
                "My Bookings",
                style: TextStyle(
                  color: Color.fromARGB(255, 6, 39, 67),
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Closes the drawer
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.location_on_outlined,
                color: Color.fromARGB(255, 6, 39, 67),
              ),
              title: const Text(
                "Manage Addresses",
                style: TextStyle(
                  color: Color.fromARGB(255, 6, 39, 67),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.settings,
                color: Color.fromARGB(255, 6, 39, 67),
              ),
              title: const Text(
                "Settings",
                style: TextStyle(
                  color: Color.fromARGB(255, 6, 39, 67),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.perm_contact_calendar,
                color: Color.fromARGB(255, 6, 39, 67),
              ),
              title: const Text(
                "About Urban Assist",
                style: TextStyle(
                  color: Color.fromARGB(255, 6, 39, 67),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.headset_mic_outlined,
                color: Color.fromARGB(255, 6, 39, 67),
              ),
              title: const Text(
                "Help & Support",
                style: TextStyle(
                  color: Color.fromARGB(255, 6, 39, 67),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(8, 300, 8, 0),
              child: Container(
                height: 40,
                width: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: const Color.fromARGB(255, 6, 39, 67),
                ),
                child: const Center(
                  child: Text(
                    "Logout",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    height: 400,
                    width: MediaQuery.of(context).size.width,
                    color: const Color.fromARGB(255, 6, 39, 67),
                  ),
                  Builder(builder: (context) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.menu),
                                iconSize: 30,
                                color: Colors.white,
                                onPressed: () {
                                  Scaffold.of(context).openDrawer();
                                },
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                        Icons.favorite_border_rounded),
                                    iconSize: 30,
                                    color: Colors.white,
                                    onPressed: () {
                                      // Scaffold.of(context).openDrawer();
                                    },
                                  ),
                                  IconButton(
                                    icon:
                                        const Icon(Icons.shopping_cart_rounded),
                                    iconSize: 30,
                                    color: Colors.white,
                                    onPressed: () {
                                      Navigator.of(context).push(
                                          MaterialPageRoute(builder: (context) {
                                        return const CartPage();
                                      }));
                                      // Scaffold.of(context).openDrawer();
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 30),
                          child: SizedBox(
                            height: 40,
                            width: 320,
                            child: TextField(
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                hintText: "Search",
                                hintStyle: GoogleFonts.headlandOne(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color:
                                        const Color.fromARGB(255, 6, 39, 67)),
                                prefixIcon: const Icon(
                                  Icons.search,
                                  color: Color.fromARGB(255, 6, 39, 67),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Colors.white,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: Colors.white,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                        Stack(
                          children: [
                            Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: AnimatedTextKit(
                                    animatedTexts: [
                                      TyperAnimatedText(
                                          'Enhancing Your Style, Your Space, and Your Comfort.',
                                          textStyle: GoogleFonts.galindo(
                                              fontSize: 30,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white)),
                                    ],
                                    repeatForever:
                                        true, // Loop the animation infinitely
                                    onTap: () {
                                      print("Tagline Tapped!");
                                    },
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(280, 100, 0, 0),
                                  child: Container(
                                    height: 120,
                                    width: 120,
                                    child: Image.asset(
                                        _imagePaths[_currentImageIndex]),
                                  ),
                                ),
                                // Padding(
                                //   padding: const EdgeInsets.only(top: 100),
                                //   child: Text(
                                //     "We Fix .You Relax",
                                //     style: TextStyle(
                                //         fontSize: 24,
                                //         fontWeight: FontWeight.w200,
                                //         color: Colors.white),
                                //   ),
                                // )
                              ],
                            )
                          ],
                        )
                      ],
                    );
                  })
                  // ClipRRect(
                  //   borderRadius: BorderRadius.circular(10),
                  //   child: SizedBox(
                  //     height: 150,
                  //     width: 150,
                  //     child: Image.asset(
                  //       "assets/Images/giphy.gif",
                  //       fit: BoxFit.cover,
                  //     ),
                  //   ),
                  // ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                "   Explore all Services",
                style: GoogleFonts.capriola(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (context) {
                        return const Beauty();
                      }));
                    },
                    child: SizedBox(
                      height: 150,
                      width: 110,
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              height: 100,
                              width: 100,
                              child: Image.asset(
                                "assets/HPage/personal_grooming.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          Text(
                            "Personal Gromming",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.capriola(
                              fontSize: 13,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (context) {
                        return const HomeServicePage();
                      }));
                    },
                    child: SizedBox(
                      height: 150,
                      width: 110,
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              height: 100,
                              width: 100,
                              child: Image.asset(
                                "assets/HPage/home_service.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          SizedBox(
                            width: 70,
                            child: Text(
                              "Home Services",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.capriola(
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (context) {
                        return const DecorHPage();
                      }));
                    },
                    child: SizedBox(
                      height: 150,
                      width: 110,
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              height: 100,
                              width: 100,
                              child: Image.asset(
                                "assets/HPage/home_decor.webp",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          SizedBox(
                            width: 80,
                            child: Text(
                              "Home Decoration",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.capriola(
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),

              Stack(
                children: [
                  SizedBox(
                    height: 360,
                    width: MediaQuery.of(context).size.width,
                    child: Image.asset("assets/HPage/pranjal_banner.jpg"),
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.fromLTRB(0, 170, 0, 50),
                  //   child: Container(
                  //     height: 150,
                  //     width: MediaQuery.of(context).size.width,
                  //     decoration: const BoxDecoration(
                  //       color: Color.fromRGBO(255, 255, 255, 0.5),
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 170, 0, 50),
                    child: Container(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        color: Color.fromRGBO(0, 0, 0, 0.3),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 200, 20, 0),
                    child: Column(
                      children: [
                        Text(
                          "Come home to clean. Book our services for a worry-free, spotless living space!",
                          style: GoogleFonts.kreon(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        // Text(
                        //   "With Urban Assist, design and construct your dream home. Our interior designers in Pune pave the way for exceptional home projects.",
                        //   textAlign: TextAlign.justify,
                        //   style: GoogleFonts.headlandOne(
                        //       fontSize: 12, fontWeight: FontWeight.w500,color:Colors.white),
                        // )
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                "   Popular Services",
                style: GoogleFonts.capriola(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  height: 370,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 245, 250, 253)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: SizedBox(
                                    height: 170,
                                    width: 170,
                                    child: Image.asset(
                                      "assets/HPage/popular_service_1.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: 170,
                                width: 170,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color.fromRGBO(255, 255, 255, 0.0),
                                        Color.fromARGB(255, 47, 47, 47),
                                      ]),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 70, 10, 50),
                                child: Text(
                                  "Plumbing",
                                  style: GoogleFonts.capriola(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: SizedBox(
                                    height: 170,
                                    width: 170,
                                    child: Image.asset(
                                      "assets/HPage/popular_service_2.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: 170,
                                width: 170,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color.fromRGBO(255, 255, 255, 0.0),
                                        Color.fromARGB(255, 47, 47, 47),
                                      ]),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 70, 10, 50),
                                child: Text(
                                  "Cleaning",
                                  style: GoogleFonts.capriola(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: SizedBox(
                                    height: 170,
                                    width: 170,
                                    child: Image.asset(
                                      "assets/HPage/popular_service_3.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: 170,
                                width: 170,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color.fromRGBO(255, 255, 255, 0.0),
                                        Color.fromARGB(255, 47, 47, 47),
                                      ]),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 70, 10, 50),
                                child: Text(
                                  "Electrician",
                                  style: GoogleFonts.capriola(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: SizedBox(
                                    height: 170,
                                    width: 170,
                                    child: Image.asset(
                                      "assets/HPage/popular_service_4.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: 170,
                                width: 170,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color.fromRGBO(255, 255, 255, 0.0),
                                        Color.fromARGB(255, 47, 47, 47),
                                      ]),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 70, 10, 50),
                                child: Text(
                                  "Carpentery",
                                  style: GoogleFonts.capriola(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    const SizedBox(width: 10),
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
                                  const SizedBox(
                                    height: 8,
                                  ),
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
                              borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(15),
                                  bottomRight: Radius.circular(15)),
                              child: Image.asset(
                                "assets/Images/banner_1.jpg",
                                width: 126.5,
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 30,
                                  ),
                                  Text(
                                    "Perfect look with Rica & O3+",
                                    style: GoogleFonts.roboto(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white),
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                    "Waxing & facial",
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
                            Image.asset(
                              "assets/Images/Kriti.png",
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
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(15),
                                  bottomRight: Radius.circular(15)),
                              child: Image.asset(
                                "assets/Images/cleaning.jpg",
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
                                  const SizedBox(
                                    height: 8,
                                  ),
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
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(15),
                                  bottomRight: Radius.circular(15)),
                              child: Image.asset(
                                "assets/Images/banner_7.jpg",
                                width: 127,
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
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(15),
                                  bottomRight: Radius.circular(15)),
                              child: Image.asset(
                                "assets/Images/cleaning2.jpg",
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 30,
                                  ),
                                  Text(
                                    "Restore Your Power, Reclaim Your Calm",
                                    style: GoogleFonts.roboto(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white),
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                    "Spa & Facial",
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
                                        //   return Menspa();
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
                            Image.asset(
                              "assets/Images/menspa.png",
                              width: 150,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 15,
              ),

              Stack(
                children: [
                  SizedBox(
                    height: 360,
                    width: MediaQuery.of(context).size.width,
                    child: Image.asset("assets/Images/spa_banner.jpg"),
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.fromLTRB(0, 170, 0, 50),
                  //   child: Container(
                  //     height: 150,
                  //     width: MediaQuery.of(context).size.width,
                  //     decoration: const BoxDecoration(
                  //       color: Color.fromRGBO(255, 255, 255, 0.5),
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(200, 20, 20, 0),
                    child: Column(
                      children: [
                        Text(
                          "Escape the ordinary, ",
                          style: GoogleFonts.headlandOne(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        Text(
                          "embrace extraordinary peace",
                          //textAlign: TextAlign.justify,
                          style: GoogleFonts.headlandOne(
                              fontSize: 16,
                              fontWeight: FontWeight.w200,
                              color: Colors.white),
                        )
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                "   Salon for Women",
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
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(40),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/women_salon_5.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/women_salon_3.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/women_salon_2.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/women_salon_4.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/women_salon_1.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/personal_grooming.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                "   Salon for Men",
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
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(40),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/salon_men_6.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/salon_men_2.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/salon_men_3.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/salon_men_4.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/salon_men_5.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 190, 186, 186)),
                            borderRadius: BorderRadius.circular(45)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: SizedBox(
                              height: 80,
                              width: 80,
                              child: Image.asset(
                                "assets/HPage/salon_men_1.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),

              /////////////////////////////////

              Text(
                "   Decorate your Home",
                style: GoogleFonts.capriola(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  height: 330,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromARGB(255, 210, 230, 247)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              height: 170,
                              width: 170,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(7),
                                  color: Colors.blueGrey[50]),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      height: 100,
                                      width: 180,
                                      color: Colors.white,
                                      child: Image.asset(
                                          "assets/HPage/decotation_HPage_2.webp")),
                                  Text(
                                    "  Renovation",
                                    textAlign: TextAlign.left,
                                    style: GoogleFonts.quattrocento(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    "  Renew your Space",
                                    style: GoogleFonts.quattrocento(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 170,
                              width: 170,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(7),
                                  color: Colors.blueGrey[50]),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      height: 100,
                                      width: 180,
                                      color: Colors.white,
                                      child: Image.asset(
                                          "assets/HPage/decotation_HPage_5.png")),
                                  Text(
                                    "  Interior Design",
                                    textAlign: TextAlign.left,
                                    style: GoogleFonts.quattrocento(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    "  Design your dream Home",
                                    style: GoogleFonts.quattrocento(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(7),
                        child: Container(
                          height: 130,
                          width: 350,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(7),
                              color: Colors.blueGrey[50]),
                          child: Row(
                            children: [
                              Container(
                                  height: 130,
                                  width: 180,
                                  color: Colors.white,
                                  child: Image.asset(
                                      "assets/HPage/decotation_HPage.webp")),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "  Painting",
                                    textAlign: TextAlign.left,
                                    style: GoogleFonts.quattrocento(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    "  Color your World",
                                    style: GoogleFonts.quattrocento(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Stack(
                children: [
                  SizedBox(
                    height: 360,
                    width: MediaQuery.of(context).size.width,
                    child: Image.asset("assets/HPage/background_image.jpg"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 170, 0, 50),
                    child: Container(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        color: Color.fromRGBO(255, 255, 255, 0.5),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 200, 20, 0),
                    child: Column(
                      children: [
                        Text(
                          "Interior Designers in Pune",
                          style: GoogleFonts.headlandOne(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "With Urban Assist, design and construct your dream home. Our interior designers in Pune pave the way for exceptional home projects.",
                          textAlign: TextAlign.justify,
                          style: GoogleFonts.headlandOne(
                              fontSize: 12, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                //height: 700,
                width: 390,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color.fromARGB(255, 238, 245, 239),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "   Customer Reviews",
                      style: GoogleFonts.capriola(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 10, 20, 10),
                      child: Container(
                        height: 200,
                        width: 330,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(7)),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(30),
                                        child: SizedBox(
                                          height: 60,
                                          width: 60,
                                          child: Image.asset(
                                            "assets/HPage/review_2.jpg",
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          25, 65, 0, 0),
                                      child: Container(
                                        height: 20,
                                        width: 43,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Color.fromARGB(
                                                255, 104, 89, 35)),
                                        child: const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "4.5",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13),
                                            ),
                                            Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 15,
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Shravani Shinde",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w900),
                                    ),
                                    Text(
                                      "Home Interior designing",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Text(
                                  "Great home service from Urban Assist! The team was on time, professional, and thorough. Super convenient—highly recommend!",
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.grey),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 10, 20, 10),
                      child: Container(
                        height: 200,
                        width: 330,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(30),
                                        child: SizedBox(
                                          height: 60,
                                          width: 60,
                                          child: Image.asset(
                                            "assets/HPage/review_3.jpg",
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          25, 65, 0, 0),
                                      child: Container(
                                        height: 20,
                                        width: 43,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Color.fromARGB(
                                                255, 104, 89, 35)),
                                        child: const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "4.3",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13),
                                            ),
                                            Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 15,
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Aditi Patil",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w900),
                                    ),
                                    Text(
                                      "Beauty Service",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Text(
                                  "I had a fantastic experience with Urban Assist's beauty service! The beautician arrived on time, was very professional, and used quality products. ",
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.grey),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 10, 20, 10),
                      child: Container(
                        height: 200,
                        width: 330,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(7)),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(30),
                                        child: SizedBox(
                                          height: 60,
                                          width: 60,
                                          child: Image.asset(
                                            "assets/HPage/review_4.jpg",
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          25, 65, 0, 0),
                                      child: Container(
                                        height: 20,
                                        width: 43,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Color.fromARGB(
                                                255, 104, 89, 35)),
                                        child: const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "4.2",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13),
                                            ),
                                            Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 15,
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Gaurav Kotwal",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w900),
                                    ),
                                    Text(
                                      "Home Renovation Service",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Text(
                                  "Urban Assist did a wonderful job on our home renovation! The team was professional, finished on time, and delivered excellent quality. Highly recommend!",
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.grey),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 10, 20, 10),
                      child: Container(
                        height: 200,
                        width: 330,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(7)),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(30),
                                        child: SizedBox(
                                          height: 60,
                                          width: 60,
                                          child: Image.asset(
                                            "assets/HPage/review_1.jpg",
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          25, 65, 0, 0),
                                      child: Container(
                                        height: 20,
                                        width: 43,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Color.fromARGB(
                                                255, 104, 89, 35)),
                                        child: const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "4.5",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13),
                                            ),
                                            Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 15,
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Anshika Bule",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w900),
                                    ),
                                    Text(
                                      "Home Painting Service",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Text(
                                  "Excellent painting service from Urban Assist! Professional, clean, and finished on time. My walls look fantastic.Satisfied with the service",
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.grey),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 10, 20, 10),
                      child: Container(
                        height: 200,
                        width: 330,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(7)),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(30),
                                        child: SizedBox(
                                          height: 60,
                                          width: 60,
                                          child: Image.asset(
                                            "assets/HPage/review_5.jpg",
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          25, 65, 0, 0),
                                      child: Container(
                                        height: 20,
                                        width: 43,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Color.fromARGB(
                                                255, 104, 89, 35)),
                                        child: const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "4.4",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13),
                                            ),
                                            Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 15,
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Subodh Yelgandharwar",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w900),
                                    ),
                                    Text(
                                      "Home Service- Carpentery",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Text(
                                  "Urban Assist provided top-notch carpentry service! The team was prompt, professional, and the results exceeded my expectations. Highly recommend!",
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.grey),
                                ),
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
