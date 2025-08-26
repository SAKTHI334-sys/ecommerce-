import 'dart:async';

import 'package:ecom_api/buttom.dart';
import 'package:flutter/material.dart';

import 'login.dart';
import 'main.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin{
  double opacity =0.0;
  double scale = 0.8;

@override
  void initState() {
    super.initState();

    Timer(Duration(milliseconds: 300), (){
      setState(() {
        opacity = 1.0;
        scale = 1.0;
      });
    }
    );
    Timer(Duration(seconds: 3), (){
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (builder)=> (pref.getString("userId") != null && pref.getString("userId")!.isNotEmpty)
              ? buttomnav(username: pref.getString("username") ?? "")
              : Login(),

      )
      );
    }
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: [Colors.yellow , Colors.orange],

      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange, Colors.orangeAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Center(

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // 🔵 Logo Animation
                AnimatedOpacity(
                  opacity: opacity,
                  duration: Duration(milliseconds: 1500),
                  child: AnimatedScale(
                    scale: scale,
                    duration: Duration(milliseconds: 1500),
                    curve: Curves.easeInOutBack,
                    child: Column(
                      children: [
                        Image(image: AssetImage("assets/logo.png"),
                        height: 150,
                        width: 150,
                        fit: BoxFit.fill,),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("          Shoppy",style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold
                          ),),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
