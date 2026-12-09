import 'dart:math';

enum Direction { up, down, left, right }

class SnakeGame {
  static const int rows = 20;
  static const int columns = 15;

  final Random random = Random();

  List<Point<int>> snake = [];
  Point<int> apple = const Point<int>(0, 0);

  Direction direction = Direction.right;
  Direction nextDirection = Direction.right;

  int score = 0;
  int level = 1;

  // Calcula el tiempo entre movimientos según el nivel
  int get speed {
    return 350 - ((level - 1) * 50);
  }

  bool gameOver = false;
  bool boardCompleted = false;

  bool gameWon = false;

  SnakeGame() {
    reset();
  }

  // Restablece los valores iniciales del juego
  void reset() {
    snake = [
      const Point<int>(7, 10),
      const Point<int>(6, 10),
      const Point<int>(5, 10),
    ];

    direction = Direction.right;
    nextDirection = Direction.right;
    score = 0;
    level = 1;
    gameOver = false;
    boardCompleted = false;
    gameWon = false;

    generateApple();
  }

  // Genera una manzana en una posición libre
  void generateApple() {
    final freeCells = <Point<int>>[];

    for (int y = 0; y < rows; y++) {
      for (int x = 0; x < columns; x++) {
        final position = Point<int>(x, y);

        if (!snake.contains(position)) {
          freeCells.add(position);
        }
      }
    }

    if (freeCells.isEmpty) {
      boardCompleted = true;
      return;
    }

    apple = freeCells[random.nextInt(freeCells.length)];
  }

  // Cambia la dirección evitando movimientos opuestos
  void changeDirection(Direction newDirection) {
    if (gameOver || boardCompleted || gameWon) return;

    if (direction == Direction.up && newDirection == Direction.down) return;

    if (direction == Direction.down && newDirection == Direction.up) return;

    if (direction == Direction.left && newDirection == Direction.right) return;

    if (direction == Direction.right && newDirection == Direction.left) return;

    nextDirection = newDirection;
  }

  // Actualiza la posición de la serpiente
  void move() {
    if (gameOver || boardCompleted || gameWon) return;

    direction = nextDirection;

    Point<int> head = snake.first;
    Point<int> newHead;

    switch (direction) {
      case Direction.up:
        newHead = Point<int>(head.x, head.y - 1);
        break;

      case Direction.down:
        newHead = Point<int>(head.x, head.y + 1);
        break;

      case Direction.left:
        newHead = Point<int>(head.x - 1, head.y);
        break;

      case Direction.right:
        newHead = Point<int>(head.x + 1, head.y);
        break;
    }

    // Comprueba si la serpiente choca con los bordes
    if (newHead.x < 0 ||
        newHead.x >= columns ||
        newHead.y < 0 ||
        newHead.y >= rows) {
      gameOver = true;
      return;
    }

    final eatsApple = newHead == apple;

    // Excluye la cola cuando esta se va a desplazar
    final body = eatsApple ? snake : snake.take(snake.length - 1);

    // Comprueba si la serpiente choca con su cuerpo
    if (body.contains(newHead)) {
      gameOver = true;
      return;
    }

    // Agrega la nueva posición de la cabeza
    snake.insert(0, newHead);

    // Aumenta la longitud al comer una manzana
    if (eatsApple) {
      score += 10;

      // Actualiza el nivel del jugador
      level = min(4, (score ~/ 50) + 1);

      // Comprueba si el jugador alcanza la victoria
      if (score >= 200) {
        gameWon = true;
      } else {
        generateApple();
      }
    } else {
      snake.removeLast();
    }
  }
}
