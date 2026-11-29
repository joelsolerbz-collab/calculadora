import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart'
    show GrammarParser, ContextModel, Expression, RealEvaluator;
import 'package:calculadora/personalizacion.dart';
import 'package:google_fonts/google_fonts.dart';

//stateless para pantalla sin cambios y stateful para pantalla con cambios
class PantallaCalculadora extends StatefulWidget {
  const PantallaCalculadora({
    super.key,
  }); //siempre poner super.key en el constructor de un widget

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
  String _pantalla =
      '0'; //variable para mostrar en la pantalla de la calculadora
  String _expresion = '';
  bool _nuevoNumero = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Personalizacion.fondo,
      body: SafeArea(
        child: Column(
          children: [
            //pantalla de la calculadora
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.centerRight,
                padding: EdgeInsets.all(16), //espacio dentro de la caja
                margin: EdgeInsets.all(8), //espacio fuera de la caja
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    Personalizacion.radioPantalla,
                  ),
                  border: Border.all(
                    color: Personalizacion.operador,
                    width: Personalizacion.grosorBorde,
                  ),
                ),
                child: Text(
                  _pantalla,
                  style: GoogleFonts.caveat(
                    fontSize: 60,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            //botones de la calculadora
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  //linea 0
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _botonCalc(
                          '%',
                          _pulsarPorcentaje,
                          Personalizacion.gatoFuncion,
                        ),
                        _botonCalc(
                          'AC',
                          _borrarPantalla,
                          Personalizacion.gatoFuncion,
                        ),
                        _botonCalc(
                          'C',
                          _borrarPantalla,
                          Personalizacion.gatoFuncion,
                        ),
                        _botonCalc(
                          '⌫',
                          _borrarUltimo,
                          Personalizacion.gatoFuncion,
                        ),
                      ],
                    ),
                  ),
                  //linea 1
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _botonCalc(
                          '7',
                          () => _pulsarNumero('7'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '8',
                          () => _pulsarNumero('8'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '9',
                          () => _pulsarNumero('9'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '/',
                          () => _pulsarOperacion('/'),
                          Personalizacion.gatoOperador,
                        ),
                      ],
                    ),
                  ),
                  //linea 2
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _botonCalc(
                          '4',
                          () => _pulsarNumero('4'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '5',
                          () => _pulsarNumero('5'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '6',
                          () => _pulsarNumero('6'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          'x',
                          () => _pulsarOperacion('*'),
                          Personalizacion.gatoOperador,
                        ),
                      ],
                    ),
                  ),
                  //linea 3
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _botonCalc(
                          '1',
                          () => _pulsarNumero('1'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '2',
                          () => _pulsarNumero('2'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '3',
                          () => _pulsarNumero('3'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '-',
                          () => _pulsarOperacion('-'),
                          Personalizacion.gatoOperador,
                        ),
                      ],
                    ),
                  ),
                  //linea 4
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _botonCalc(
                          '0',
                          () => _pulsarNumero('0'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '.',
                          () => _pulsarNumero('.'),
                          Personalizacion.gatoNumero,
                        ),
                        _botonCalc(
                          '=',
                          _calcularResultado,
                          Personalizacion.gatoFuncion,
                        ),
                        _botonCalc(
                          '+',
                          () => _pulsarOperacion('+'),
                          Personalizacion.gatoOperador,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _botonCalc(String text, VoidCallback accion, String imagen) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(4),
        child: GestureDetector(
          onTap: accion,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(imagen, fit: BoxFit.contain),

              Transform.translate(
                 offset: Offset(0, 6),  //-6 pixels
                  child: Transform.scale( //escala de la imagen a relacion del contenedor
                  scaleX: 1.2,
                  scaleY: 0.7,
                  child: Image.asset(Personalizacion.bigotes, fit: BoxFit.contain),
  ),
),

              Text(
                text,
                style: GoogleFonts.caveat(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //función para actualizar la pantalla al pulsar un número
  void _pulsarNumero(String n) {
    setState(() {
      if (_nuevoNumero) {
        if (n == '.') {
          _pantalla = '0.';
        } else {
          _pantalla = n;
        }
        _nuevoNumero = false;
      } else if (_pantalla == '0' && n == '.') {
        _pantalla = '0.';
      } else if (_pantalla == '0') {
        _pantalla = n;
      } else if (n == '.' && _pantalla.contains('.')) {
        // No hacer nada si ya hay un punto decimal
      } else {
        _pantalla += n;
      }
    });
  }

  //función para borrar la pantalla al pulsar el botón C
  void _borrarPantalla() {
    setState(() {
      _pantalla = '0';
      _expresion = '';
      _nuevoNumero = false;
    });
  }

  //borrar el último dígito de la pantalla al pulsar el botón ⌫
  void _borrarUltimo() {
    setState(() {
      if (_pantalla == 'Error' ||
          _pantalla == 'Infinity' ||
          _pantalla == '-Infinity') {
        _pantalla = '0';
      } else if (_pantalla.length <= 1) {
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

  void _calcularResultado() {
    setState(() {
      try {
        String cuenta = _expresion + _pantalla;
        GrammarParser parsear = GrammarParser();
        ContextModel cm = ContextModel();
        Expression expresion = parsear.parse(
          cuenta,
        ); //hace la operación matemática y devuelve el resultado
        double resultado = RealEvaluator(cm).evaluate(expresion).toDouble();

        if (resultado % 1 == 0) {
          _pantalla = resultado.toInt().toString(); //si el resultado es un número entero, lo muestra sin decimales
        } else {
          _pantalla = resultado.toString(); //si el resultado es un número decimal, lo muestra con decimales
        }

        _expresion = '';
        _nuevoNumero = true;
      } catch (e) {
        _pantalla = 'Error';
        _expresion = '';
        _nuevoNumero = true;
      }
    });
  }

  void _pulsarPorcentaje() {
    setState(() {
      try {
        double primero = double.parse(_pantalla);
        double resultado = primero / 100;
        if (resultado % 1 == 0) {
          _pantalla = resultado.toInt().toString();
          _nuevoNumero = true;
        } else {
          _pantalla = resultado.toString();
          _nuevoNumero = true;
        }
      } catch (e) {
        _pantalla = 'Error';
        _expresion = '';
        _nuevoNumero = true;
      }
    });
  }
}
