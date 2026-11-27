import 'package:fitfocus_app/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:fitfocus_app/main.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

 class _MyAppState extends State<MyApp> {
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
     brightness: Brightness.light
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
