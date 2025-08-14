import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:gastos_app/Components/Screens/Complete_Profile/Complete_Profile.dart';
import 'package:gastos_app/Components/Screens/Login_Succes/Login_Succes.dart';
import 'package:gastos_app/Components/Screens/Main/Menu.dart';
import 'package:gastos_app/Components/Screens/OTP/Otp.dart';
import 'package:gastos_app/Components/Screens/Sign_In/Sign_In.dart';
import 'package:gastos_app/Components/Screens/Sing_Up/RegisterNew_User.dart';
import 'package:gastos_app/Components/Screens/Splash/Splash.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if(kIsWeb){
    // Inicializar Firebase para web con la configuración específica
    await Firebase.initializeApp(
      options: const FirebaseOptions ( 
      apiKey: "AIzaSyCeAE8kO157MCRxZYbSghJB_vkn2mGu6PQ",
      authDomain: "gastosapp-a9fe7.firebaseapp.com",
      projectId: "gastosapp-a9fe7",
      storageBucket: "gastosapp-a9fe7.firebasestorage.app",
      messagingSenderId: "833931089157",
      appId: "1:833931089157:web:9ae155feafb6f0a323536c"));
    } else {
        // Inicializar Firebase para otras plataformas (Android, iOS, etc.)
        await Firebase.initializeApp();
    }
    // Después de inicializar Firebase, corre la aplicación
    runApp(const MyApp());
  }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gastos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Splash(),
      routes: {
        Sign_In.routeName: (context) =>  Sign_In(),
        RegisterNew_User.routeName: (context) => RegisterNew_User(),
        Menu.routeName: (context) => const Menu(),
        LoginSuccess.routeName: (context) => LoginSuccess(),
        Complete_Profile.routeName: (context) =>  Complete_Profile(),
        OTP.routeName: (context) => OTP(),

      },
    );
  }
}

