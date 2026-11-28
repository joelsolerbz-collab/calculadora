import 'package:flutter/material.dart';

//stateless para pantalla sin cambios y stateful para pantalla con cambios
class PantallaCalculadora extends StatefulWidget {
  const PantallaCalculadora({super.key}); //siempre poner super.key en el constructor de un widget

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
String _pantalla = '0'; //variable para mostrar en la pantalla de la calculadora


  @override
  Widget build(BuildContext context) {
return Scaffold(
  body: Column(
    children: [
      //pantalla de la calculadora
      Expanded(flex: 1, child: Container(
        alignment: Alignment.centerRight, //alinear el texto a la derecha del contenedor
        padding: EdgeInsets.all(16), //espaciado interno del contenedor
        child: Text(_pantalla, style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
      )),


      //botones de la calculadora
      Expanded(flex: 3, child: Column(
          children: [
            //linea 1
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('7'),
                _botonCalc('8'),
                _botonCalc('9'),
                _botonCalc('/'),
              ],
            )),
            //linea 2
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('4'),
                _botonCalc('5'),
                _botonCalc('6'),
                _botonCalc('x'),
              ],
            )),
            //linea 3
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('1'),
                _botonCalc('2'),
                _botonCalc('3'),
                _botonCalc('-'),
              ],
            )),
            //linea 4
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('0'),
                _botonCalc('.'),
                _botonCalc('='),
                _botonCalc('+'),
              ],
            )),
          ],

      ),
      ),
    ],
  ),
);
  }
  Widget _botonCalc(String text) { //widget para crear botones de la calculadora
    return Expanded( child: ElevatedButton( onPressed: () {
      setState(() {
        _pantalla = text; //agregar el texto del botón a la pantalla
      });
    }, child: Text(text)));
  }
}






         // crossAxisAlignment: CrossAxisAlignment.stretch, //comportamiento del eje cruzado
         // children: [
         //   Expanded(child: ElevatedButton(onPressed: () {}, child: Text('7'))), //flex sirve para dar proporción de espacio a los widgets hijos
         //   Expanded(child: ElevatedButton(onPressed: () {}, child: Text('8'))),
         //   Expanded(child: ElevatedButton(onPressed: () {}, child: Text('9'))),
         //   Expanded(child: ElevatedButton(onPressed: () {}, child: Text('+'))),
         // ],