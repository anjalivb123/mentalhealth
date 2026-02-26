import 'package:authentication/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options:FirebaseOptions(
      apiKey:"AIzaSyD-zPkMFfjsJeCJVupUc91aOCb7pAFBJxU",
      appId:"1:962047858877:android:97fa609add1b6f9502ffd4",
      messagingSenderId:"962047858877",
      projectId:"project2-1baca", 

    ),
  );
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,);
   
  }
}