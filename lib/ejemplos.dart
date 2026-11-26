import 'package:material_ui/material_ui.dart';
import 'package:probas_stf/ejemplos2.dart';



void main(List<String> args) {
  runApp(MaterialApp(
    home: Fiestra1(), //omitir el widget del medio
  ));
}


class PantallaContador extends StatefulWidget {
  const new({super.key});

  @override
  State<PantallaContador> createState() => _PantallaContadorState();
}

class _PantallaContadorState extends State<PantallaContador> {
    int _contador = 0;

    void incrementar(){
        setState(() {
           _contador ++;
            print("Valor _contador: $_contador");
        });
       
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(children: [Text("CONTADOR:  $_contador"), 
        ElevatedButton(onPressed: incrementar, child: Text("Incrementar contador"))]),
    );
  }
}



