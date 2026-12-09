import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../game/snake_game.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final SnakeGame game = SnakeGame();

  Timer? timer;
  bool isPlaying = false;
  bool isPaused = false;
  StreamSubscription<AccelerometerEvent>? accelerometerSubscription;

  // lectura del acelerómetro

  // Inicia el control mediante el acelerómetro
  @override
  void initState() {
    super.initState();

    accelerometerSubscription =
        accelerometerEventStream(
          samplingPeriod: const Duration(milliseconds: 100),
        ).listen(
          (event) {
            if (!isPlaying || isPaused) return;

            final double x = event.x;
            final double y = event.y;

            // Detecta la inclinación horizontal
            if (x.abs() > y.abs()) {
              if (x > sensitivity) {
                game.changeDirection(Direction.left);
              } else if (x < -sensitivity) {
                game.changeDirection(Direction.right);
              }
            } else {
              // Detecta la inclinación vertical
              if (y > sensitivity) {
                game.changeDirection(Direction.down);
              } else if (y < -sensitivity) {
                game.changeDirection(Direction.up);
              }
            }
          },
          onError: (Object error) {
            debugPrint('Error del acelerómetro: $error');
          },
        );
  }

  double sensitivity = 3.0;

  // Inicia una nueva partida

  // Inicia una nueva partida
// Inicia una nueva partida
void startGame() {
  timer?.cancel();

  setState(() {
    game.reset();
    isPlaying = true;
    isPaused = false;
  });

  startTimer();
}

// Pausa o reanuda la partida
void togglePause() {
  if (!isPlaying) return;

  setState(() {
    isPaused = !isPaused;
  });

  if (isPaused) {
    timer?.cancel();
  } else {
    startTimer();
  }
}

  // Controla el movimiento automático de la serpiente
  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(Duration(milliseconds: game.speed), (timer) {
      final previousLevel = game.level;

      setState(() {
        game.move();

        if (game.gameOver || game.boardCompleted || game.gameWon) {
          timer.cancel();
          isPlaying = false;
        }
      });

      // Actualiza la velocidad cuando cambia el nivel
      if (isPlaying && game.level != previousLevel) {
        startTimer();
      }
    });
  }

  // Libera los recursos al cerrar la pantalla
  @override
  void dispose() {
    timer?.cancel();
    accelerometerSubscription?.cancel();
    super.dispose();
  }

  // Construye cada celda del tablero
  Widget buildCell(int index) {
    final int x = index % SnakeGame.columns;
    final int y = index ~/ SnakeGame.columns;

    final position = Point<int>(x, y);

    Color color = const Color(0xFF21182D);

    if (position == game.snake.first) {
      color = const Color(0xFFD0A6FF);
    } else if (game.snake.contains(position)) {
      color = const Color(0xFF9664D4);
    }

    return Container(
      margin: const EdgeInsets.all(0.5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
      child: position == game.apple && !game.boardCompleted && !game.gameWon
          ? const FittedBox(child: Text('🍎'))
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gravity Snake'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Puntos: ${game.score}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Nivel: ${game.level}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD0A6FF),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Text(
                'Manzanas: ${game.score ~/ 10}/20',
                style: const TextStyle(fontSize: 15, color: Colors.white70),
              ),

              const SizedBox(height: 8),

              LinearProgressIndicator(
                value: (game.score / 200).clamp(0.0, 1.0).toDouble(),
                backgroundColor: const Color(0xFF30243D),
                color: const Color(0xFF9664D4),
                minHeight: 8,
                borderRadius: BorderRadius.circular(10),
              ),

              const SizedBox(height: 12),

              // Muestra el tablero del juego
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: SnakeGame.columns / SnakeGame.rows,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFF9664D4),
                          width: 2,
                        ),
                      ),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: SnakeGame.columns,
                            ),
                        itemCount: SnakeGame.rows * SnakeGame.columns,
                        itemBuilder: (context, index) {
                          return buildCell(index);
                        },
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              if (game.gameOver)
                const Text(
                  '¡Has perdido!',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              if (game.gameWon || game.boardCompleted)
                const Text(
                  '¡Has ganado!',
                  style: TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              const Icon(
                Icons.screen_rotation,
                size: 32,
                color: Color(0xFF9664D4),
              ),

              const SizedBox(height: 8),

              const Text(
                'Inclina el celular para mover la serpiente',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.white70),
              ),

              const SizedBox(height: 8),

              ElevatedButton(
                onPressed: startGame,
                child: Text(
                  isPlaying ? 'Reiniciar partida' : 'Iniciar partida',
                ),
              ),

              if (isPlaying)
              ElevatedButton(
                onPressed: togglePause,
                child: Text(
                  isPaused ? 'Reanudar partida' : 'Pausar partida',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
