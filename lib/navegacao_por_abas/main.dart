import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AppReceitas(),
  ));
}

class AppReceitas extends StatefulWidget {
  const AppReceitas({super.key});

  @override
  State<AppReceitas> createState() => _AppReceitasState();
}

class _AppReceitasState extends State<AppReceitas> {
  int _abaAtual = 0;

  // Cores diferentes para cada aba
  final List<Color> _cores = [
    Colors.deepOrange,
    Colors.amber.shade800,
    Colors.green.shade700,
  ];

  // As 3 telas do aplicativo
  final List<Widget> _telas = [
    // 1. TELA INÍCIO (Com cantos arredondados)
    Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20), // Deixa a imagem arredondada
            child: Image.network(
              'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400',
              height: 180,
              width: 280,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(Icons.restaurant, size: 100),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Bem-vindo ao Sabor em Casa!',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ),

    // 2. TELA NOTÍCIAS (ListView com 5 manchetes)
    ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ListTile(
          leading: Icon(Icons.local_dining),
          title: Text('Restaurante brasileiro é eleito o melhor da América Latina'),
        ),
        ListTile(
          leading: Icon(Icons.local_dining),
          title: Text('5 dicas simples para deixar o bolo de cenoura mais fofinho'),
        ),
        ListTile(
          leading: Icon(Icons.local_dining),
          title: Text('Festival gastronômico reúne chefs renomados neste fim de semana'),
        ),
        ListTile(
          leading: Icon(Icons.local_dining),
          title: Text('O segredo do ponto perfeito para massas artesanais'),
        ),
        ListTile(
          leading: Icon(Icons.local_dining),
          title: Text('Receitas rápidas na airfryer batem recorde de buscas'),
        ),
      ],
    ),

    // 3. TELA PERFIL (Sem foto externa e com o nome Junior)
    Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 55,
            backgroundColor: Colors.green.shade100,
            child: Icon(
              Icons.person,
              size: 60,
              color: Colors.green.shade700,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Junior',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SaborApp'),
        backgroundColor: _cores[_abaAtual],
        foregroundColor: Colors.white,
      ),
      body: _telas[_abaAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _abaAtual,
        type: BottomNavigationBarType.shifting,
        onTap: (index) {
          setState(() {
            _abaAtual = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: 'Início',
            backgroundColor: _cores[0],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.newspaper),
            label: 'Notícias',
            backgroundColor: _cores[1],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: 'Perfil',
            backgroundColor: _cores[2],
          ),
        ],
      ),
    );
  }
}