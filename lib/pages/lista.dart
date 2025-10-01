import '../class/tb_usuario2.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:listadeusuarios/class/ip.dart';

class Listahomeusuario extends StatefulWidget {
  const Listahomeusuario({super.key});

  @override
  State<Listahomeusuario> createState() => _ListahomeusuarioState();
}

class _ListahomeusuarioState extends State<Listahomeusuario> {

  List<dynamic> usuarios = [];
  List<Tb_usuario2> tb_usuario = [];
  List<Widget> cards = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BuscaUsuario();
  }

  void BuscaUsuario() async{
    final url = Uri.parse("${APIIP.enderecoip}/api/usuarios");
    http.Response response = await http.get(url);
    if(response.statusCode == 200){
      setState(() {
        usuarios = json.decode(response.body);
        usuarios.forEach((user){
            tb_usuario.add(Tb_usuario2(user['id'],user['cpfCliente'],user['usuario'],user['senha'],user['cargo'],));
        });
        tb_usuario.forEach((a){cards.add(a.Mostrar());});
      });
    }else{
       throw Exception("Erro ao carregar os dados");
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de Usuarios no Banco"),backgroundColor: Colors.blue,),
      body: Column(children: cards),
      );
  }
}