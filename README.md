# Gravity Snake

## Descripción

Gravity Snake es un videojuego móvil desarrollado con Flutter y Dart, inspirado en el juego de la serpiente. El jugador controla la dirección de la serpiente mediante la inclinación del dispositivo móvil, utilizando el acelerómetro.

## Objetivo del juego

Recolectar 20 manzanas y alcanzar una puntuación de 200 puntos, evitando chocar con las paredes y el cuerpo de la serpiente.

## Funcionalidades

- Control mediante el acelerómetro.
- Generación aleatoria de manzanas.
- Crecimiento de la serpiente.
- Sistema de puntuación.
- Cuatro niveles de dificultad.
- Aumento progresivo de la velocidad.
- Condiciones de victoria y derrota.
- Pausa, reanudación y reinicio de la partida.

## Sensor utilizado

Se utiliza el acelerómetro del dispositivo móvil mediante la librería `sensors_plus`.

El sensor proporciona los valores de los ejes X, Y y Z. Para controlar la serpiente se utilizan los ejes X e Y, que permiten detectar la inclinación horizontal y vertical del dispositivo.

Se establece una sensibilidad de 3.0 para evitar movimientos involuntarios.

## Niveles de dificultad

| Nivel | Puntuación | Tiempo entre movimientos |
|---|---|---|
| 1 | 0-40 | 350 ms |
| 2 | 50-90 | 300 ms |
| 3 | 100-140 | 250 ms |
| 4 | 150-190 | 200 ms |

El jugador obtiene 10 puntos por cada manzana y aumenta de nivel cada cinco manzanas recolectadas.

## Tecnologías utilizadas

- Flutter.
- Dart.
- Sensors Plus.
- Git y GitHub.

## Arquitectura del proyecto

El proyecto separa la lógica del videojuego de la interfaz gráfica.

- `lib/game/snake_game.dart`: contiene la lógica del juego, movimientos, colisiones, puntuación y niveles.
- `lib/screens/game_screen.dart`: contiene la interfaz gráfica, lectura del acelerómetro, temporizador y controles de la partida.
- `lib/main.dart`: contiene la configuración inicial, tema y orientación de la aplicación.

## Instalación y ejecución

1. Clonar el repositorio.
2. Abrir una terminal dentro del proyecto.
3. Instalar las dependencias con `flutter pub get`.
4. Conectar un dispositivo Android.
5. Ejecutar `flutter run`.

## Generación de la APK

Para generar el archivo APK, ejecutar:

`flutter build apk --release`

El archivo generado se encuentra en:

`build/app/outputs/flutter-apk/app-release.apk`

## Capturas de pantalla

# pantalla inicia:

<img width="377" height="765" alt="image" src="https://github.com/user-attachments/assets/42d79539-9be6-4341-898d-bd467653a38f" />

# juego comenzado:

<img width="369" height="757" alt="image" src="https://github.com/user-attachments/assets/2bbcd25a-63c3-465c-a506-674d36c5b77d" />

# botón pausa:

<img width="373" height="772" alt="image" src="https://github.com/user-attachments/assets/5231806b-637b-4a07-b8d8-1e3fa30551d0" />

# perdida de nivel:

<img width="374" height="778" alt="image" src="https://github.com/user-attachments/assets/602a0738-7411-4fee-88a5-23a02a00b5e3" />


## Autor

Justin Paladines
