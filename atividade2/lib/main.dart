import 'package:flutter/material.dart';
import 'Tela2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Tela1(),
    );
  }
}

class Tela1 extends StatefulWidget {
  const Tela1({super.key});

  @override
  State<Tela1> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<Tela1> {
  String? escolhaUsuario;
  bool marcado = false;
  String? erroDropdown;
  TextEditingController idadeController = TextEditingController();
  String? erroIdade;

  TextEditingController nomeController = TextEditingController();
  String? erroNome;

  TextEditingController emailController = TextEditingController();
  String? erroEmail;

  void validarTermos() {
    if (marcado == false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Você precisa aceitar os termos!"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void validarGenero() {
    if (escolhaUsuario == null) {
      setState(() {
        erroDropdown = "Selecione um gênero";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Selecione um gênero!"),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      setState(() {
        erroDropdown = null;
      });
    }
  }

  void validarIdade() {
    String valor = idadeController.text;

    if (valor.isEmpty) {
      setState(() {
        erroIdade = "Digite sua idade";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Digite sua idade!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      int idade = int.parse(valor);

      if (idade < 18) {
        setState(() {
          erroIdade = "Idade mínima de 18 anos";
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Idade mínima de 18 anos!"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (idade > 120) {
        setState(() {
          erroIdade = "Idade inválida";
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Idade inválida!"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      setState(() {
        erroIdade = null;
      });

    } catch (e) {
      setState(() {
        erroIdade = "Digite apenas números";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Digite apenas números na idade!"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void validarNome() {
    if (nomeController.text.isEmpty) {
      setState(() {
        erroNome = "Digite seu Nome";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Digite seu nome!"),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      setState(() {
        erroNome = null;
      });
    }
  }

  void validarEmail() {
    String email = emailController.text;

    if (email.isEmpty) {
      setState(() {
        erroEmail = "Digite seu Email";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Digite seu email!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

    if (!emailRegex.hasMatch(email)) {
      setState(() {
        erroEmail = "Email inválido! Use o formato: Exemplo@De.Email";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Email inválido! Exemplo: usuario@email.com"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      erroEmail = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cadastro de Usuário"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 30),
            TextField(
              controller: nomeController,
              decoration: InputDecoration(
                labelText: "Nome",
                hintText: "Digite o seu Nome",
                errorText: erroNome,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: idadeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Idade",
                hintText: "Coloque sua idade",
                errorText: erroIdade,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "Digite o seu Email",
                errorText: erroEmail,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: escolhaUsuario,
              hint: Text("Selecione o sexo"),
              decoration: InputDecoration(
                labelText: "Sexo",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                errorText: erroDropdown,
              ),
              items: ['Masculino', 'Feminino', 'Outro'].map((String valor) {
                return DropdownMenuItem<String>(
                  value: valor,
                  child: Text(valor),
                );
              }).toList(),
              onChanged: (novoValor) {
                setState(() {
                  escolhaUsuario = novoValor;
                  erroDropdown = null;
                });
              },
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Checkbox(
                  value: marcado,
                  onChanged: (bool? valorDado) {
                    setState(() {
                      marcado = valorDado ?? false;
                    });
                  },
                ),
                Text("Aceito os termos de uso"),
              ],
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: Size(200, 50),
              ),
              onPressed: () {
                validarNome();
                validarIdade();
                validarEmail();
                validarGenero();
                validarTermos();

                if (erroNome == null &&
                    erroIdade == null &&
                    erroEmail == null &&
                    erroDropdown == null &&
                    marcado == true) {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Tela2(
                        nome: nomeController.text,
                        idade: idadeController.text,
                        email: emailController.text,
                        genero: escolhaUsuario!,
                        termosAceitos: marcado,
                      ),
                    ),
                  );
                }
              },
              child: Text(
                "Cadastrar",
                style: TextStyle(color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }
}