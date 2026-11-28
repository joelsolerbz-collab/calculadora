import 'package:flutter/material.dart';

//stateless para pantalla sin cambios y stateful para pantalla con cambios
class PantallaCalculadora extends StatefulWidget {
  const PantallaCalculadora({super.key}); //siempre poner super.key en el constructor de un widget

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
String _pantalla = '0'; //variable para mostrar en la pantalla de la calculadora
String _expresion = '';
bool _nuevoNumero = false;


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
            //linea 0
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('%', _borrarPantalla),
                _botonCalc('AC', _borrarPantalla),
                _botonCalc('C', _borrarPantalla),
                _botonCalc('⌫', _borrarUltimo),
              ],
            )),


            //linea 1
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('7', () => _pulsarNumero('7')),
                _botonCalc('8', () => _pulsarNumero('8')),
                _botonCalc('9', () => _pulsarNumero('9')),
                _botonCalc('/', () => _pulsarOperacion('/')),
              ],
            )),
            //linea 2
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('4', () => _pulsarNumero('4')),
                _botonCalc('5', () => _pulsarNumero('5')),
                _botonCalc('6', () => _pulsarNumero('6')),
                _botonCalc('x', () => _pulsarOperacion('*')),
              ],
            )),
            //linea 3
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('1', () => _pulsarNumero('1')),
                _botonCalc('2', () => _pulsarNumero('2')),
                _botonCalc('3', () => _pulsarNumero('3')),
                _botonCalc('-', () => _pulsarOperacion('-')),
              ],
            )),
            //linea 4
            Expanded(child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _botonCalc('0', () => _pulsarNumero('0')),
                _botonCalc('.', () => _pulsarNumero('.')),
                _botonCalc('=', () {}),
                _botonCalc('+', () => _pulsarOperacion('+')),
              ],
            )),
          ],

      ),
      ),
    ],
  ),
);
  }
  Widget _botonCalc(String text, VoidCallback accion) { //widget para crear botones de la calculadora
    return Expanded( child: ElevatedButton( onPressed: accion, child: Text(text)));
  }

  //función para actualizar la pantalla al pulsar un número
  void _pulsarNumero(String n) { 
    setState(() {
      if (_nuevoNumero) {
        _pantalla = n;
        _nuevoNumero = false;
      } else if (_pantalla == '0') {
        _pantalla = n;
      } else {
        _pantalla += n;
      }
    });
  }

  //función para borrar la pantalla al pulsar el botón C
  void _borrarPantalla() {
    setState(() {
      _pantalla = '0';
    });
  }
  //borrar el último dígito de la pantalla al pulsar el botón ⌫
  void _borrarUltimo() {
    setState(() {
      if (_pantalla.length <= 1) {
        _pantalla = '0';
      } else {
        _pantalla = _pantalla.substring(0, _pantalla.length - 1);
      }
    });
  }
  //función para utilizar las operaciones matemáticas
  void _pulsarOperacion(String op) {
    setState(() {
      if (_nuevoNumero == true && _expresion.isNotEmpty) {
        _expresion = _expresion.substring(0, _expresion.length - 1) + op;
      } else {
        _expresion += _pantalla + op;
      }
      _nuevoNumero = true;
    });
  }

}






         // crossAxisAlignment: CrossAxisAlignment.stretch, //comportamiento del eje cruzado
         // children: [
         //   Expanded(child: ElevatedButton(onPressed: () {}, child: Text('7'))), //flex sirve para dar proporción de espacio a los widgets hijos
         //   Expanded(child: ElevatedButton(onPressed: () {}, child: Text('8'))),
         //   Expanded(child: ElevatedButton(onPressed: () {}, child: Text('9'))),
         //   Expanded(child: ElevatedButton(onPressed: () {}, child: Text('+'))),
         // ],