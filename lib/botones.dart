import 'package:material_ui/material_ui.dart';



void main(List<String> args) {
  runApp(MiAplicacion());
}



class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, title: "Mi aplicacion", home: PaginaPrincipal());
  }
}


class PaginaPrincipal extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Center(child: Text("Mis botones")),),
    body: Column(children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: 
      [Padding(
        padding: const EdgeInsets.all(8.0),
        child: MiBoton(textoBoton: "Sumar 1", numero: 1, colorFondo: Colors.green, colorLetra: Colors.red,),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: MiBoton(textoBoton: "Sumar 2", numero: 2, colorFondo: Colors.black, colorLetra: Colors.white,),
      )],
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: MiBoton(textoBoton: "Sumar 3", numero: 3, colorFondo: Colors.blue, colorLetra: Colors.pinkAccent,),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: MiBoton(textoBoton: "Sumar 4", numero: 4, colorFondo: Colors.purpleAccent, colorLetra: Colors.orange,),
      )])
    ],), );
  }
}


class MiBoton extends StatefulWidget {
  final String textoBoton;
  final int numero;
  final Color colorFondo;
  final Color colorLetra;
  const new({super.key, required this.textoBoton, required this.numero, required this.colorFondo, required this.colorLetra});
  

  @override
  State<MiBoton> createState() => _MiBotonState();
}

class _MiBotonState extends State<MiBoton> {
  int _contador = 0;
  void sumar(){
    setState(() {
      _contador += widget.numero;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      ElevatedButton(
        onPressed: sumar ,
        child: Text(widget.textoBoton),
        style: ElevatedButton.styleFrom(backgroundColor: widget.colorFondo, foregroundColor: widget.colorLetra),
         ),
         Text("Contador: $_contador")] );
  }
}