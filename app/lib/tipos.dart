import 'package:flutter/material.dart';

class Tipos extends StatelessWidget {
  const Tipos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tipos de Ondas'),
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.purple,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Image(image: AssetImage('assets/images/onda.jpg')),
          Card(
            child: ListTile(
              leading: Icon(Icons.water, color: Colors.purple),
              title: Text('Ondas mecânicas', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                'Precisam de um meio material para se propagar.\n'
                'Exemplo: som, ondas na água, vibração em cordas.',
              ),
            ),
          ),
          Image(image: AssetImage('assets/images/eletromagnetica.png')),
          Card(
            child: ListTile(
              leading: Icon(Icons.wb_sunny, color: Colors.purple),
              title: Text('Ondas eletromagnéticas', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                'Não precisam de meio material para se propagar.\n'
                'Exemplo: luz, ondas de rádio, micro-ondas.',
              ),
            ),
          ),
          Image(image: AssetImage('assets/images/transversal.jpg')),

          Card(
            child: ListTile(
              leading: Icon(Icons.swap_horiz, color: Colors.purple),
              title: Text('Ondas transversais', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                'A vibração ocorre perpendicularmente à direção de propagação.\n'
                'Exemplo: ondas em uma corda, luz.',
              ),
            ),
          ),
          Image(image: AssetImage('assets/images/longitudinal.jpg')),

          Card(
            child: ListTile(
              leading: Icon(Icons.arrow_forward, color: Colors.purple),
              title: Text('Ondas longitudinais', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                'A vibração ocorre na mesma direção da propagação.\n'
                'Exemplo: som no ar.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
