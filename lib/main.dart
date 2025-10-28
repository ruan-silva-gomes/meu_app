import 'package:flutter/material.dart';
import 'package:meu_app/ui/home_screen.dart';
import 'package:meu_app/ui/login_screen.dart';
//inportando a biblioteca dart linguagem do flutter//

void main() {
  runApp(BancoDouroApp());
}
// widget sem estado ou seja: ele nao muda depois de desenhado na tela
// exemplo: a logo de um app, ele nao muda sozinho é semple igual
class BancoDouroApp extends StatelessWidget{
    const BancoDouroApp({super.key});

   @override
   Widget build(BuildContext context) {
    //contêiner raiz do app, gerencio tema, navegação e rotas etc...
    //se eu coloco const no materialApp eu torno ele constante , mas o conteúdo dentro dele nao é 100% constante
      return  MaterialApp(
        routes: { 
          "login": (context) => const LoginScreen(),
          "home" :(context) => HomeScreen(),  
        },
        //Scafold é um widget fundamental no FLutter, utilizando para cria tela
        initialRoute: "login",
      );
   }
}