import 'package:flutter/material.dart';

class Tela2 extends StatelessWidget {
  final String nome;
  final String idade;
  final String email;
  final String genero;
  final bool termosAceitos;

  const Tela2({
    super.key,
    required this.nome,
    required this.idade,
    required this.email,
    required this.genero,
    required this.termosAceitos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirmação"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Dados Cadastrados",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Text("Nome: $nome", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text("Idade: $idade anos", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text("Email: $email", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text("Sexo: $genero", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text(
              "Termos aceitos: ${termosAceitos ? "Sim" : "Não"}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  child: const Text("Voltar"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  child: const Text("Editar"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}