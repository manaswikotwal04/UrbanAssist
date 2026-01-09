import "package:firebase_core/firebase_core.dart";
import "package:flutter/material.dart";
import "package:urban_assist/view/home_page_code.dart";

//import "package:urban_assist/view/home_page_code.dart";

//import "./urban_assist_decor.dart";

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
          apiKey: "AIzaSyCyUybfo3MS8xb-lRuH276jDnVNuEKsP3s",
          appId: "1:368742977890:android:0cf636756ec8d0b6e3dc3b",
          messagingSenderId: "368742977890",
          projectId: "urbanassist-42681",),);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}