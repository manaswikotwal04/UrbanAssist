import "package:flutter/material.dart";
import "package:urban_assist/view/home_page_code.dart";
import "login.dart";

import "sessiondata.dart";
//import 'home.dart';

class SplashScreen extends StatelessWidget{
  const SplashScreen({super.key});

  void navigate(BuildContext context){
    Future.delayed(  
      const Duration(seconds: 3),
      () async{  
       // bool status = false;

        await SessionData.getSessionData();

        if(SessionData.isLogin!){
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context){
              return const  LoginScreen( 
                //emailId:SessionData.emailId!,
              );
            })
          );
        }
         else {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context){
              return  HomePage();
            })
          );
        }
      }
    );
  }

  @override
  Widget build(BuildContext context){
    navigate(context);
    return  Scaffold(
      backgroundColor: const Color.fromARGB(255, 6, 39, 67),
      body:Center(
        child:SizedBox(
          width:250,
          height:250,
          child:Image.asset(
            "assets/Pranjal/logo_white.ico",
          )
          
        ),
      )
    );
    
  }
}