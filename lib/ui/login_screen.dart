import 'package:flutter/material.dart';
import 'package:meu_app/ui/styles/colors.dart';




//CLASS: MOLDE para criar objetos | StatelessWidget di que essa tela não muda sozinha.
class LoginScreen extends StatelessWidget {
  //É o nome do Widget | é uma etiqueta para identificar o widget
  // super.key é como  um RG - serve para identificar ela caso existam outras iguais
  const LoginScreen ({super.key});
// "Vou reescrever um método que já existe na clase pai (StatelessWidget)"
  @override
  // Build é o arquiteto | Widget é o tipo de dado que oflutter desenha
  //TUDO É WIDGET | context é o "mapa" do app, que indica onde essa tela está.
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Stack(
        children: [
          Image.asset("assets/images/banner.png"),
          Align(
            alignment: Alignment.bottomLeft,
            child: Image.asset("assets/images/stars.png")),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              //sempre o eixo principal é vertical,sempre o mainAxisAlignment diz como vocÊ quer distribuir
              // is widgets nesse eixo, CENTRO DA VERTICAL
              mainAxisAlignment: MainAxisAlignment.center,
              //eixo horizontal / transversal
               crossAxisAlignment: CrossAxisAlignment.stretch,
              // eixo vertical/ transversal
              children:<Widget>[
                const SizedBox(height: 128),
              Image.asset("assets/images/logo.png",
              width: 160,
              height: 100,
              ),
                Column(
                   crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 32),
                    Text('Sistemas de Gestão de Contas',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                    ),
                    ),
                            TextFormField(
                    decoration: const InputDecoration(
                      label: Text("E-mail"),
                    ),
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                    obscureText: true,// para esconder o texto digitado
                    decoration: const InputDecoration(
                      label: Text("Senha"),
                    ),
                            ),
                            const SizedBox(height: 32),
                            ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacementNamed(context, "home");
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(AppColor.orange),
                    ),
                    child: const Text("Entrar",
                    style: TextStyle(color: Colors.black),
                    ),
                            ),
                  ],
                )
              ] 
            ),
          ),
        ],
      ),
    );
  }
}