import 'package:flutter/material.dart';

import 'dart:async';
import 'dart:math';

import 'package:google_fonts/google_fonts.dart';

import 'menu_lateral.dart';

class Enlace13 extends StatefulWidget {
  const Enlace13({super.key});

  @override
  State<Enlace13> createState() => _Enlace13State();
}

class _Enlace13State extends State<Enlace13> {
  static const int duracionRonda = 30;
  static const double imageSize = 64;

  Random generadorPos = Random();
  int imageNum = 0;
  Timer? temporizador;
  Timer? temporizadorImage;
  int tiempoRestante = duracionRonda;
  int puntos = 0;

  bool jugando = false;
  double posX = 24;
  double posY = 24;

  int tiempoVidaImg = 2;

  double anchoTablero = 0;
  double altoTablero = 0;

  @override
  void dispose() {
    temporizador?.cancel();
    super.dispose();
  }

  void calcularPosicionImage() {
    imageNum = Random().nextInt(4) + 1;
    if (!jugando) return;
    final double maxX = anchoTablero - imageSize;
    final double maxY = altoTablero - imageSize;
    tiempoVidaImg = 2;

    posX = maxX > 0 ? generadorPos.nextDouble() * maxX : 0;
    posY = maxY > 0 ? generadorPos.nextDouble() * maxY : 0;

    temporizadorImage = Timer.periodic(const Duration(seconds: 1), (
      Timer timer,
    ) {
      setState(() {
        if (tiempoVidaImg > 1) {
          tiempoVidaImg--;
        } else {
          puntos = puntos - 2;
          calcularPosicionImage();
          timer.cancel();
        }
      });
    });
  }

  void iniciarPartida() {
    temporizador?.cancel();
    temporizadorImage?.cancel();
    setState(() {
      puntos = 0;
      tiempoRestante = duracionRonda;
      jugando = true;
      calcularPosicionImage();
    });
    if (jugando) {
      temporizador = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
        setState(() {
          if (tiempoRestante > 1) {
            tiempoRestante--;
          } else {
            tiempoRestante = 0;
            jugando = false;
            timer.cancel();
          }
        });
      });
    }
  }

  void detenerPartida() {
    temporizador?.cancel();
    temporizadorImage?.cancel();
    setState(() {
      jugando = false;
      tiempoRestante = duracionRonda;
    });
  }

  void pulsarObjetivo() {
    if (!jugando) return;
    setState(() {
      puntos++;
      temporizadorImage?.cancel();
      calcularPosicionImage();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio13")),
      drawer: MenuLateral(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Center(child: Text("Pulsar en la imagen")),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 450,
                    width: double.infinity,
                    child: LayoutBuilder(
                      builder: (BuildContext tablero, BoxConstraints limites) {
                        anchoTablero = limites.maxWidth;
                        altoTablero = limites.maxHeight;
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.amber.withAlpha(50),
                          ),
                          child: Stack(
                            children: <Widget>[
                              if (!jugando)
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Text(
                                      "Partida terminada",
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              if (jugando)
                                Positioned(
                                  left: posX,
                                  top: posY,
                                  child: GestureDetector(
                                    onTap: pulsarObjetivo,
                                    child: SizedBox(
                                      width: imageSize,
                                      height: imageSize,
                                      child: Image.asset(
                                        "assets/imageRandom" +
                                            imageNum.toString() +
                                            ".jpg",
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(5),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                  textStyle: TextStyle(color: Colors.white),
                                ),
                                onPressed: iniciarPartida,
                                child: Text("Empezar partida"),
                              ),
                            ),
                          ),
                          Expanded(child: Text("$puntos puntos")),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
