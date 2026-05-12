import 'package:flutter/material.dart';

class Caracteristica extends StatelessWidget {
  const Caracteristica({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Características das Ondas'),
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
          Image(image: AssetImage('assets/images/carc.jpg')),
          Card(
            child: ListTile(
              leading: Icon(Icons.straighten, color: Colors.purple),
              title: Text('Amplitude (A)'),
              subtitle: Text(
                'Máxima distância entre a posição de equilíbrio e o ponto da onda. '
                'Relacionada à energia da onda.',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.swap_horiz, color: Colors.purple),
              title: Text('Comprimento de onda (λ)'),
              subtitle: Text(
                'Distância entre dois pontos equivalentes consecutivos da onda, '
                'como crista a crista ou vale a vale.',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.schedule, color: Colors.purple),
              title: Text('Frequência (f)'),
              subtitle: Text(
                'Número de oscilações por segundo. Medida em Hertz (Hz).',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.timelapse, color: Colors.purple),
              title: Text('Período (T)'),
              subtitle: Text(
                'Tempo necessário para uma oscilação completa da onda.',
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.speed, color: Colors.purple),
              title: Text('Velocidade de propagação (v)'),
              subtitle: Text(
                'Velocidade com que a onda se desloca no meio. '
                'Dada por v = λ · f.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
