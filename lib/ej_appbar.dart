import 'dart:async';

import 'package:material_ui/material_ui.dart';



// texto, callback


void main(List<String> args) {
  runApp(MiAplicacion());
}


class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "mi pagina", home: PaginaPrincipal(), debugShowCheckedModeBanner: false,);
  }
}

class PaginaPrincipal extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(onPressed: () => print("olaaaaaaa"), child: Icon(Icons.computer)),
      appBar: AppBar(
        title: Text("A miña Appbar"),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.green,
        elevation: 4,
        shadowColor: Colors.green,
        leading: IconButton(onPressed: () => print("pulsao") , icon: Icon(Icons.school),),
        actions: [
          IconButton(onPressed: () => print("pulsao") , icon: Icon(Icons.person),),
          IconButton(onPressed: () => print("pulsao") , icon: Icon(Icons.thunderstorm), tooltip: "info del boton",)
        ],
        
      ),
      body: Center(child: Text("Exemplo"),),);
  }
}