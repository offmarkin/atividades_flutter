import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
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
  String _visor = '0';
  String _historico = '';
  double? _primeiroNumero;
  String? _operador;
  bool _limparVisorNoProximoDigito = false;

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
    _visor = _visor.length > 1 ? _visor.substring(0, _visor.length - 1) : '0';
  }

  void _adicionarDigito(String digito) {
    if (_visor == 'Erro' || _limparVisorNoProximoDigito) {
      _visor = digito;
      _limparVisorNoProximoDigito = false;
      return;
    }
    _visor = _visor == '0' ? digito : _visor + digito;
  }

  void _adicionarPontoDecimal() {
    if (_limparVisorNoProximoDigito) {
      _visor = '0.';
      _limparVisorNoProximoDigito = false;
      return;
    }
    if (!_visor.contains('.')) _visor += '.';
  }

  void _selecionarOperador(String novoOperador) {
    if (_visor == 'Erro') return;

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
          _visor = 'Erro';
          _historico = '';
          _primeiroNumero = null;
          _operador = null;
          _limparVisorNoProximoDigito = true;
          return;
        }
        resultado = _primeiroNumero! / segundoNumero;
        break;
    }

    _historico =
    '${_formatarNumero(_primeiroNumero!)} $_operador ${_formatarNumero(segundoNumero)}';
    _visor = _formatarNumero(resultado);
    _primeiroNumero = null;
    _operador = null;
    _limparVisorNoProximoDigito = true;
  }

  String _formatarNumero(double numero) {
    if (numero % 1 == 0) return numero.toInt().toString();
    return double.parse(numero.toStringAsFixed(6)).toString();
  }

  Widget _botao(
      String texto, {
        Color corFundo = Colors.white,
        Color corTexto = const Color(0xFF1E293B),
        int flex = 1,
      }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: FilledButton(
          onPressed: () => _onBotaoPressionado(texto),
          style: FilledButton.styleFrom(
            backgroundColor: corFundo,
            foregroundColor: corTexto,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20),
          ),
          child: Text(
            texto,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const corOperadorFundo = Color(0xFFE0E7FF); // Azul pastel suave
    const corOperadorTexto = Color(0xFF4338CA); // Índigo
    const corAcaoFundo = Color(0xFFF1F5F9); // Cinza claro
    const corDestaque = Color(0xFF4F46E5); // Índigo vibrante para o '='

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            // Visor minimalista
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _historico,
                      style: const TextStyle(fontSize: 20, color: Color(0xFF94A3B8)),
                    ),
                    const SizedBox(height: 6),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _visor,
                        style: const TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Teclado limpo
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _botao('C', corFundo: corAcaoFundo, corTexto: Colors.redAccent, flex: 2),
                          _botao('⌫', corFundo: corAcaoFundo),
                          _botao('÷', corFundo: corOperadorFundo, corTexto: corOperadorTexto),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _botao('7'),
                          _botao('8'),
                          _botao('9'),
                          _botao('×', corFundo: corOperadorFundo, corTexto: corOperadorTexto),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _botao('4'),
                          _botao('5'),
                          _botao('6'),
                          _botao('-', corFundo: corOperadorFundo, corTexto: corOperadorTexto),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _botao('1'),
                          _botao('2'),
                          _botao('3'),
                          _botao('+', corFundo: corOperadorFundo, corTexto: corOperadorTexto),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _botao('0', flex: 2),
                          _botao('.'),
                          _botao('=', corFundo: corDestaque, corTexto: Colors.white),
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