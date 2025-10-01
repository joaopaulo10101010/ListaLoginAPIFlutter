import 'package:flutter/services.dart';
import 'package:listadeusuarios/pages/cadastro.dart';
import 'package:listadeusuarios/pages/lista.dart';
import 'class/ip.dart';
import 'class/tb_usuario.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';



// ANTES DE RODAR O PROJETO, ATUALIZE O ENDEREÇO DA API NA CLASSE APIIP NO ARQUIVO IP.DART



void main(){
  runApp(const MaterialApp(home: ListaHome(),debugShowCheckedModeBanner: false,));
}

class ListaHome extends StatefulWidget {
  const ListaHome({super.key});

  @override
  State<ListaHome> createState() => _ListaHomeState();
}

class _ListaHomeState extends State<ListaHome> {

  TextEditingController controlleruser = TextEditingController();
  TextEditingController controllersenha = TextEditingController();

  List<dynamic> usuarios = [];
  List<Tb_usuario> tb_usuario = [];
  List<Widget> cards = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void redirecionarCadastro(){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>CadastroPage()));
  }
  void redirecionarlista(){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Listahomeusuario()));
  }

  void BuscaUsuario() async{
    print("Realizar a busca da api");
    final url = Uri.parse("${APIIP.enderecoip}/api/usuarios");
    http.Response response = await http.get(url);
    if(response.statusCode == 200){
      setState(() {
        usuarios = json.decode(response.body);
        usuarios.forEach((user){
            if(user['usuario'] == controlleruser.text && user['senha'] == controllersenha.text){titulo = "Login permitido";}

            Tb_usuario tb_usuario = Tb_usuario();
            tb_usuario.id_usuario = user['id'];
            tb_usuario.cpf_cli = user['cpfCliente'];
            tb_usuario.usuario_cli = user['usuario'];
            tb_usuario.senha_cli = user['senha'];
            tb_usuario.img_caminho = user['imagemCaminho'];
            tb_usuario.cargo_cli = user['cargo'];
        });
      });
      // await Future.delayed(const Duration(seconds: 3));
      redirecionarlista();

    }else{
       throw Exception("Erro ao carregar os dados");
    }
  }

  String titulo = "Digite o Login";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo),backgroundColor: Colors.blue,),
      body: Container(padding: EdgeInsets.all(10),child: Column(children: [Text("Digite seus dados"),
      SizedBox(height: 10,),
      TextField(controller: controlleruser, decoration: InputDecoration(hint: Text("Usuario")),), 
      TextField(controller: controllersenha, decoration: InputDecoration(hint: Text("senha")),),
      SizedBox(height: 20,),
      ElevatedButton(onPressed: BuscaUsuario,style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),backgroundColor: Colors.yellow,),child: Text("Logar",style: TextStyle(color: Colors.white))),
      SizedBox(height: 5,),
      ElevatedButton(onPressed: redirecionarCadastro,style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),backgroundColor: const Color.fromARGB(255, 255, 142, 13),),child: Text("Cadastrar",style: TextStyle(color: Colors.white)))
      ]),),
      
      );
  }
}


