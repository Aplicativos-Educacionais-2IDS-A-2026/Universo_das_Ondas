import 'package:flutter/material.dart';
import 'caracteristica.dart';
import 'classificacao.dart';
import 'tipos.dart';
import 'formula.dart';
import 'quiz.dart';
import 'sobre.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,

        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('../assets/images/logo.png', height: 60),

            const SizedBox(width: 10),

            const Text(
              'Universo da Física',
              style: TextStyle(color: Colors.white, fontSize: 25),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'ONDULATÓRIA',
                style: TextStyle(fontSize: 30),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Image(image: AssetImage('assets/images/ex1.jpg')),
              const SizedBox(height: 20),

              const Text(
                'Ondas são perturbações que se propagam no espaço ou em um meio, transportando energia sem que haja transporte permanente de matéria. Isso significa que as partículas do meio apenas oscilam em torno de suas posições de equilíbrio enquanto a energia da perturbação avança.\n\n'
                'Esse tipo de fenômeno pode ocorrer em diferentes contextos físicos, como em superfícies de líquidos, no ar e até no vácuo, dependendo da natureza da onda. Em todos os casos, o que se observa é uma variação que se desloca ao longo do tempo, carregando informação energética de um ponto a outro.\n\n'
                'Durante a propagação, as ondas podem sofrer efeitos como reflexão, refração e interferência, alterando sua direção, velocidade ou padrão de propagação conforme interagem com meios ou outras ondas.\n\n'
                'Na descrição ondulatória, o foco está no comportamento da perturb\ação: como ela se propaga, como interage com o ambiente e como transfere energia ao longo do percurso, independentemente do tipo específico de origem física.',
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Caracteristica()),
                  );
                },
                child: Text('Características'),
              ),
              const SizedBox(height: 10),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Classificacao()),
                  );
                },
                child: Text('Classificação'),
              ),
              const SizedBox(height: 10),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Tipos()),
                  );
                },
                child: Text('Tipos de ondas'),
              ),
              const SizedBox(height: 10),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Formula()),
                  );
                },
                child: Text('Fórmulas'),
              ),
              const SizedBox(height: 10),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Quiz()),
                  );
                },
                child: Text('Quiz'),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Sobre()),
                  );
                },
                child: Text('Sobre'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
