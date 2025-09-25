import 'package:flutter/material.dart';

class Tb_usuario2{

  int id_usuario;
  String cpf_cli;
  String usuario_cli;
  String senha_cli;
  String cargo_cli;

  Tb_usuario2(this.id_usuario,this.cpf_cli,this.usuario_cli,this.senha_cli,this.cargo_cli);

  Widget Mostrar(){
    return Column(children: [
      Row(children: [Text("ID:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(id_usuario.toString())],),
      Row(children: [Text("CPF:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(cpf_cli)],),
      Row(children: [Text("Usuario:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(usuario_cli)],),
      Row(children: [Text("Senha:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(senha_cli)],),
      Row(children: [Text("Cargo:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(cargo_cli)],),
      Divider(),
    ],);
  }
}