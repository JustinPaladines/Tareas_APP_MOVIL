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

<img width="751" height="1600" alt="image" src="https://github.com/user-attachments/assets/32090d64-7d62-4897-9ad9-16a8c395ad6e" />

  
<img width="765" height="1600" alt="image" src="https://github.com/user-attachments/assets/a40b56a7-b8cb-41f5-b734-899f01de3a79" />


<img width="776" height="1600" alt="image" src="https://github.com/user-attachments/assets/92e12a4a-49da-4caa-a4e4-839ae3e9acef" />


<img width="763" height="1600" alt="image" src="https://github.com/user-attachments/assets/0bd8425e-9136-4d8f-9c01-bf6bce66a84b" />


## Autor

Justin Paladines
