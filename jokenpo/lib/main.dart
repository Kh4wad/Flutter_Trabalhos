import 'package:flutter/material.dart';
import 'package:jokenpo/teladois.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Tela1(),
    );
  }
}
class Tela1 extends StatelessWidget {
  const Tela1({super.key});


  @override
  Widget build(BuildContext context) {

    int N = 0;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pedra,Papel, Tesoura', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
      body: Column(
        children: [
          SizedBox(height: 40),
          Image.asset('assets/imagens/padrao.png', width: 140, height: 140),
           SizedBox(height: 10),
           Text('Escolha do APP', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
           SizedBox(height: 150),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => teladois(N:1))
                    );
                },
                  child: Image.asset('assets/imagens/pedra.png', width: 97, height: 97)
              ),
              SizedBox(width: 30),
              GestureDetector(

                onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => teladois(N:2))
                    );
                },
               child: Image.asset('assets/imagens/papel.png', width: 97, height: 97)
              ),

               SizedBox(width: 30),

              GestureDetector(
                onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => teladois(N: 3))
                    );
                },
                 child: Image.asset('assets/imagens/tesoura.png', width: 100, height: 100)
              ),
            ],
          )
        ],
      ),
    );
  }
}