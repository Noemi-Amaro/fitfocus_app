import 'package:fitfocus_app/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:fitfocus_app/main.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
 // Inicializa o Firebase com as opções da plataforma atual
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform);

  runApp(const FitFocusApp());
}

class FitFocusApp extends StatefulWidget{
  const FitFocusApp({super.key});
  @override
  State<FitFocusApp> createState() => _FitFocusAppState();
}

 class _FitFocusAppState extends State<FitFocusApp> {
    ThemeMode modoAtual = ThemeMode.system;

     void alterarTema(ThemeMode novoModo){
    setState(() {
      modoAtual = novoModo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitFocus',

// tema claro
   theme: ThemeData(
     colorScheme: ColorScheme.fromSeed(seedColor:Colors.deepOrange),
     brightness: Brightness.light,
     ),
    

// tema escuro
darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 247, 175, 82),  //cor que personaliza a tela de aparência
          brightness: Brightness.dark,
        ),
      ),

themeMode: modoAtual,
     
     //Primeita tela
     
      //home: const HomeScreen(),
      home: HomeScreen(
        onToggleTheme: alterarTema,
        currentThemeMode: modoAtual,)   
    );

  }
}
