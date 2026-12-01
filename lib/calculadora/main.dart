import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const CalculadoraScreen(),
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  // Variáveis de Estado
  String _visor = '0';
  String _historico = '';
  double? _primeiroNumero;
  String? _operador;
  bool _limparVisorNoProximoDigito = false;

  // Método central para tratar o pressionamento dos botões
  void _onBotaoPressionado(String valor) {
    setState(() {
      if (valor == 'C') {
        _limparTudo();
      } else if (valor == '⌫') {
        _apagarUltimoDigito();
      } else if (valor == '+' || valor == '-' || valor == '×' || valor == '÷') {
        _selecionarOperador(valor);
      } else if (valor == '=') {
        _calcularResultado();
      } else if (valor == '.') {
        _adicionarPontoDecimal();
      } else {
        _adicionarDigito(valor);
      }
    });
  }

  void _limparTudo() {
    _visor = '0';
    _historico = '';
    _primeiroNumero = null;
    _operador = null;
    _limparVisorNoProximoDigito = false;
  }

  void _apagarUltimoDigito() {
    if (_limparVisorNoProximoDigito) return;
    if (_visor.length > 1) {
      _visor = _visor.substring(0, _visor.length - 1);
    } else {
      _visor = '0';
    }
  }

  void _adicionarDigito(String digito) {
    if (_visor == 'Erro') {
      _visor = digito;
      return;
    }

    if (_limparVisorNoProximoDigito) {
      _visor = digito;
      _limparVisorNoProximoDigito = false;
    } else {
      _visor = _visor == '0' ? digito : _visor + digito;
    }
  }

  void _adicionarPontoDecimal() {
    if (_limparVisorNoProximoDigito) {
      _visor = '0.';
      _limparVisorNoProximoDigito = false;
      return;
    }
    if (!_visor.contains('.')) {
      _visor += '.';
    }
  }

  void _selecionarOperador(String novoOperador) {
    if (_visor == 'Erro') return;

    // Permite encadear operações (ex: 5 + 3 * 2)
    if (_primeiroNumero != null && _operador != null && !_limparVisorNoProximoDigito) {
      _calcularResultado();
    }

    _primeiroNumero = double.tryParse(_visor);
    _operador = novoOperador;
    _historico = '${_formatarNumero(_primeiroNumero!)} $_operador';
    _limparVisorNoProximoDigito = true;
  }

  void _calcularResultado() {
    if (_primeiroNumero == null || _operador == null) return;

    final double? segundoNumero = double.tryParse(_visor);
    if (segundoNumero == null) return;

    double resultado = 0;
    bool erroDivisaoPorZero = false;

    switch (_operador) {
      case '+':
        resultado = _primeiroNumero! + segundoNumero;
        break;
      case '-':
        resultado = _primeiroNumero! - segundoNumero;
        break;
      case '×':
        resultado = _primeiroNumero! * segundoNumero;
        break;
      case '÷':
        if (segundoNumero == 0) {
          erroDivisaoPorZero = true;
        } else {
          resultado = _primeiroNumero! / segundoNumero;
        }
        break;
    }

    if (erroDivisaoPorZero) {
      _visor = 'Erro';
      _historico = 'Divisão por zero';
    } else {
      _historico =
      '${_formatarNumero(_primeiroNumero!)} $_operador ${_formatarNumero(segundoNumero)} =';
      _visor = _formatarNumero(resultado);
    }

    _primeiroNumero = null;
    _operador = null;
    _limparVisorNoProximoDigito = true;
  }


  String _formatarNumero(double numero) {
    if (numero % 1 == 0) {
      return numero.toInt().toString();
    }

    return double.parse(numero.toStringAsFixed(6)).toString();
  }


  Widget _construirBotao(
      String texto, {
        Color corFundo = const Color(0xFF2E2F38),
        Color corTexto = Colors.white,
        int flex = 1,
      }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          onPressed: () => _onBotaoPressionado(texto),
          style: ElevatedButton.styleFrom(
            backgroundColor: corFundo,
            foregroundColor: corTexto,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(vertical: 22),
            elevation: 2,
          ),
          child: Text(
            texto,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color corOperador = Color(0xFF4B5EFC);
    const Color corAcao = Color(0xFF4E505F);

    return Scaffold(
      backgroundColor: const Color(0xFF17171C),
      appBar: AppBar(
        title: const Text('Calculadora'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Área do Visor
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _historico,
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.grey,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        _visor,
                        style: const TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),


            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _construirBotao('C', corFundo: corAcao, flex: 2),
                          _construirBotao('⌫', corFundo: corAcao),
                          _construirBotao('÷', corFundo: corOperador),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _construirBotao('7'),
                          _construirBotao('8'),
                          _construirBotao('9'),
                          _construirBotao('×', corFundo: corOperador),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _construirBotao('4'),
                          _construirBotao('5'),
                          _construirBotao('6'),
                          _construirBotao('-', corFundo: corOperador),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _construirBotao('1'),
                          _construirBotao('2'),
                          _construirBotao('3'),
                          _construirBotao('+', corFundo: corOperador),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _construirBotao('0', flex: 2),
                          _construirBotao('.'),
                          _construirBotao('=', corFundo: corOperador),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}