import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:listadeusuarios/class/ip.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  
  TextEditingController controllercpf = TextEditingController();
  TextEditingController controllerusuario = TextEditingController();
  TextEditingController controllersenha = TextEditingController();
  TextEditingController controllernome = TextEditingController();
  TextEditingController controlleremail = TextEditingController();
    void CadastrarAPI() async{
      try{
          dynamic corpo = 
          { 
            "cpf": controllercpf.text,
            "nome": controllernome.text,
            "email": controlleremail.text,
            "senha": controllersenha.text,
            "usuario": controllerusuario.text
          };

        final url = Uri.parse("${APIIP.enderecoip}/api/usuarios/cadastro");
        http.Response response = await http.post(url, headers: {"Content-Type": "application/json"}, body: json.encode(corpo));
        print("Os status da api: ${response.statusCode}");
      }
      catch(ex)
      {
        print("erro");
      }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Cadastro"),backgroundColor: Colors.orange,),
    
    body: Container(padding: EdgeInsets.all(10),
    child: Column(children: [
      Text("Digite os dados para o Cadastro"),
      TextField(controller: controllercpf, decoration: InputDecoration(hint: Text("CPF")),), 
      TextField(controller: controllernome, decoration: InputDecoration(hint: Text("Nome")),), 
      TextField(controller: controllerusuario, decoration: InputDecoration(hint: Text("Usuario")),), 
      TextField(controller: controllersenha, decoration: InputDecoration(hint: Text("Senha")),), 
      TextField(controller: controlleremail, decoration: InputDecoration(hint: Text("Email")),), 
      ElevatedButton(onPressed: CadastrarAPI,style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),backgroundColor: Colors.yellow,),child: Text("Cadastrar",style: TextStyle(color: const Color.fromARGB(255, 255, 177, 33)))),
    ],),
    ),
    
    );
  }
}