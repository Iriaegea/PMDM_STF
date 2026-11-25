import 'package:material_ui/material_ui.dart';


void main(List<String> args) {
  runApp(MiAplicacion());
}



class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Mi aplicacion", home: PaginaPrincipal(),);
  }
}



class PaginaPrincipal extends StatefulWidget {
  const new({super.key});

  @override
  State<PaginaPrincipal> createState() => _PaginaPrincipalState();
}

class _PaginaPrincipalState extends State<PaginaPrincipal> {
  int _contador = 0;
  void sumar(){
    _contador ++;
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(children: [
      Text("Contador : $_contador"),
      ElevatedButton(onPressed: sumar, child: Text("Pulsa para sumar"))
    ],),);
  }
}
