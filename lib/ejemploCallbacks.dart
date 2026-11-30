import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:probas_stf/botones.dart';


// texto, callback


void main(List<String> args) {
  runApp(MiAplicacion());
}


class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "mi pagina", home: PaginaPrinc());
  }
}


class PaginaPrinc extends StatelessWidget {
  const new({super.key});
  void imprimir(){
    print("Hola caracola");
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: 
    AppBar(title:Text("Callbacks"),),
    body: Column(children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: MiBoton(texto: "boton1", funcion: () => print("hola") , ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: MiBoton(texto: "boton2", funcion: imprimir),
      )
    ],),
    );
  }
}



class MiBoton extends StatelessWidget {
  final String texto;
  final void Function() funcion; //voidCallback
  const new({super.key, required this.texto, required this.funcion });
  @override
  Widget build(BuildContext context) {
     return ElevatedButton(onPressed: funcion, child:Text(texto));
  }
}

