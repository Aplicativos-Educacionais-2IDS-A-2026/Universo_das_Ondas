import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  int questaoAtual = 0;
  int? opcaoSelecionada;
  bool respondido = false;
  int acertos = 0;

  final List<Map<String, dynamic>> questoes = const [
    {
      'pergunta': 'Qual é a fórmula correta da velocidade das ondas?',
      'opcoes': ['v = f / λ', 'v = λ / f', 'v = λ · f', 'v = λ + f'],
      'correta': 2,
    },
    {
      'pergunta': 'O que é frequência?',
      'opcoes': [
        'Distância entre cristas',
        'Número de oscilações por segundo',
        'Tempo de uma onda',
        'Energia da onda',
      ],
      'correta': 1,
    },
    {
      'pergunta': 'O que é comprimento de onda?',
      'opcoes': [
        'Tempo de oscilação',
        'Altura da onda',
        'Distância entre dois pontos iguais consecutivos',
        'Velocidade da onda',
      ],
      'correta': 2,
    },
    {
      'pergunta': 'O que é amplitude?',
      'opcoes': [
        'Distância entre cristas',
        'Energia da onda',
        'Máxima distância da posição de equilíbrio',
        'Velocidade da onda',
      ],
      'correta': 2,
    },
    {
      'pergunta': 'O que são ondas mecânicas?',
      'opcoes': [
        'Ondas que não precisam de meio',
        'Ondas eletromagnéticas',
        'Ondas que precisam de meio material',
        'Ondas de luz',
      ],
      'correta': 2,
    },
    {
      'pergunta': 'Exemplo de onda eletromagnética:',
      'opcoes': ['Som', 'Luz', 'Ondas na água', 'Vibração de corda'],
      'correta': 1,
    },
    {
      'pergunta': 'O que é período?',
      'opcoes': [
        'Número de oscilações por segundo',
        'Tempo de uma oscilação completa',
        'Distância entre cristas',
        'Energia transportada',
      ],
      'correta': 1,
    },
    {
      'pergunta': 'Qual unidade da frequência?',
      'opcoes': ['Metro', 'Segundo', 'Hertz', 'Joule'],
      'correta': 2,
    },
    {
      'pergunta': 'O som é uma onda:',
      'opcoes': [
        'Eletromagnética transversal',
        'Mecânica longitudinal',
        'Eletromagnética longitudinal',
        'Mecânica transversal no vácuo',
      ],
      'correta': 1,
    },
    {
      'pergunta': 'Ondas transversais vibram:',
      'opcoes': [
        'Na mesma direção da propagação',
        'Em círculo',
        'Perpendicular à propagação',
        'Sem direção definida',
      ],
      'correta': 2,
    },
  ];

  void selecionar(int index) {
    if (respondido) return;

    setState(() {
      opcaoSelecionada = index;
      respondido = true;

      if (index == questoes[questaoAtual]['correta']) {
        acertos++;
      }
    });
  }

  void proxima() {
    if (questaoAtual < questoes.length - 1) {
      setState(() {
        questaoAtual++;
        opcaoSelecionada = null;
        respondido = false;
      });
    } else {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Quiz Finalizado 🎉'),
          content: Text(
            'Você acertou $acertos de ${questoes.length} questões!',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                setState(() {
                  questaoAtual = 0;
                  opcaoSelecionada = null;
                  respondido = false;
                  acertos = 0;
                });
              },
              child: const Text('Reiniciar'),
            ),
          ],
        ),
      );
    }
  }

  Color corOpcao(int index, int correta) {
    if (!respondido) return Colors.purple;

    if (index == correta) return Colors.green;

    if (index == opcaoSelecionada) return Colors.red;

    return Colors.purple;
  }

  @override
  Widget build(BuildContext context) {
    final q = questoes[questaoAtual];
    final correta = q['correta'] as int;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        centerTitle: true,
        backgroundColor: Colors.purple,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              q['pergunta'],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ...List.generate(
              q['opcoes'].length,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  onPressed: respondido ? null : () => selecionar(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: corOpcao(index, correta),
                    foregroundColor: Colors.white,
                  ),
                  child: Text(q['opcoes'][index]),
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (respondido)
              Text(
                opcaoSelecionada == correta ? '✔ Correto!' : '✘ Errado!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: opcaoSelecionada == correta
                      ? Colors.green
                      : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

            const SizedBox(height: 20),

            if (respondido)
              ElevatedButton(
                onPressed: proxima,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Próxima'),
              ),
          ],
        ),
      ),
    );
  }
}
