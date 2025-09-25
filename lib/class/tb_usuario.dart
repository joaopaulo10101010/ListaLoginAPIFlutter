import 'package:flutter/material.dart';

class Tb_usuario{

  int id_usuario = 0;
  String cpf_cli = "";
  String usuario_cli = "";
  String senha_cli = "";
  String img_path = "";
  String img_caminho = "";
  String cargo_cli = "";
  bool ativo_cli = true;

  Widget Mostrar(){
    return Column(children: [
      Row(children: [Text("ID:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(id_usuario.toString())],),
      Row(children: [Text("CPF:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(cpf_cli)],),
      Row(children: [Text("Usuario:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(usuario_cli)],),
      Row(children: [Text("Senha:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(senha_cli)],),
      Row(children: [Text("Caminho da imagem:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(img_caminho)],),
      Row(children: [Text("Cargo:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(cargo_cli)],),
      Divider(),
    ],);
  }
}

