import 'package:material_ui/material_ui.dart';


void main(List<String> args) {
  runApp(MiApp());
}

class MiApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home:Fiestra1());
  }
}


class Contador extends StatefulWidget {
  final int numero;
  final String titulo;
  const new({required this.numero, required this.titulo, super.key});

  @override
  State<Contador> createState() => _ContadorState();
}


class _ContadorState extends State<Contador> {
  int _contador = 0;

  void sumar(){
    return
      setState(() {
        _contador += widget.numero;
      });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text(widget.titulo)) ,
      body: Center(
        child: Column(children: [
        Text("Contador: $_contador"),
        ElevatedButton(onPressed: sumar, child: Text("Pulsa para sumar ${widget.numero}"))]),
      ),);
  }
}



class Fiestra1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hola"),),
      body: Center(child: 
      ElevatedButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Contador(numero: 2, titulo: "Hola"))); //no devolvemos nada , no hace falta poner <void>
      }, 
      child: Text("Ir a contador")),),
    );
  }
}