import 'package:flutter/material.dart';

class teladois extends StatefulWidget {
  final int N;
  const teladois({super.key, required this.N});

  @override
  State<teladois> createState() => _State();
}

class _State extends State<teladois> {

  Widget Jogador(int N){

  if(N == 1){
  return Image.asset('assets/imagens/pedra.png', width: 140, height: 140, alignment: Alignment.center);
  }else if(N == 2){
  return Image.asset('assets/imagens/papel.png', width: 140, height: 140, alignment: Alignment.center);
  }else if(N == 3){
  return Image.asset('assets/imagens/tesoura.png', width: 140, height: 140, alignment: Alignment.center);
  }
return Container();
  }

  Widget Oponente(int N){
  int O = widget.N;
  if(O == 3){
  return Image.asset('assets/imagens/pedra.png', width: 140, height: 140, alignment: Alignment.center);
  }else if(O == 1){
  return Image.asset('assets/imagens/papel.png', width: 140, height: 140, alignment: AlignmentGeometry.center);
  }else if(O == 2){
  return Image.asset('assets/imagens/tesoura.png', width: 140, height: 140, alignment: Alignment.center);
  }
  return Container();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedra,Papel, Tesoura', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column (
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            SizedBox(height: 5),
               Oponente(widget.N),
              SizedBox(height: 10),
           Text('Escolha do APP', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
           SizedBox(height: 80),
          Jogador(widget.N),
           SizedBox(height: 10),
           Text('Sua escolha', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
           SizedBox(height: 40),
          Image.asset('assets/imagens/perder.png', width: 170, height: 170, fit: BoxFit.contain,),
           SizedBox(height: 10),
           Text('Voce Perdeu/venceu', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
           SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5),)),
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Jogar novamente",  style: TextStyle(fontSize: 24, color: Colors.white),),),
          ],
          ),
      ),
    );
  }
}
