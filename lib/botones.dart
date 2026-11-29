import 'package:material_ui/material_ui.dart';



void main(List<String> args) {
  runApp(MiAplicacion());
}


class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Aplicacion de iria", home: PaginaPrincipal());
  }
}

class PaginaPrincipal extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(title: Center(child: Text("CONTADORES")),),
    body:Column(

        
        children: [
          Row(children: [
            Padding(
              padding: EdgeInsetsGeometry.all(8), 
              child: MiBoton(textoBoton: "sumar 1", n: 1)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MiBoton(textoBoton: "sumar 2", n:2),
            )
          ],),
          Row(children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MiBoton(textoBoton: "sumar 3", n:3),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MiBoton(textoBoton: "sumar 4", n:4),
            )
          ],)
          ],
      ),
    );
  }
}



class MiBoton extends StatefulWidget {
  final String textoBoton;
  final int n;
  


  const new({super.key, required this.textoBoton, required this.n});

  @override
  State<MiBoton> createState() => _MiBotonState();
}

class _MiBotonState extends State<MiBoton> {
  int _contador = 0;
  void sumar (int n){
    setState(() {
      _contador  += n;
    });


  }
  @override
  Widget build(BuildContext context) {
    return Row(
        children: [
          ElevatedButton(onPressed: () => sumar(widget.n), child: Text(widget.textoBoton)),
          Text("Contador: $_contador")
        ],
      );
  }
}