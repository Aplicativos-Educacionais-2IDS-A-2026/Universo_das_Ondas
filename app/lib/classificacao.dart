import 'package:flutter/material.dart';

class Classificacao extends StatelessWidget {
  const Classificacao({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Classificação das Ondas'),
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
          Image(image: AssetImage('assets/images/class.jpg')),
          Card(
            child: ListTile(
              leading: Icon(Icons.waves, color: Colors.purple),
              title: Text('Natureza', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                '• Ondas mecânicas: precisam de um meio material para se propagar (som, ondas na água).\n\n'
                '• Ondas eletromagnéticas: não precisam de meio material (luz, ondas de rádio).',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.swap_calls, color: Colors.purple),
              title: Text('Direção de vibração', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                '• Transversais: vibração perpendicular à propagação da onda.\n\n'
                '• Longitudinais: vibração na mesma direção da propagação.',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.straighten, color: Colors.purple),
              title: Text('Dimensão de propagação', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                '• Unidimensionais: propagam-se em uma linha (corda).\n\n'
                '• Bidimensionais: propagam-se em uma superfície (água).\n\n'
                '• Tridimensionais: propagam-se em todas as direções (som no ar).',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.category, color: Colors.purple),
              title: Text('Tipo de energia', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                '• Ondas progressivas: transportam energia de um ponto a outro.\n\n'
                '• Ondas estacionárias: não há transporte líquido de energia.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
