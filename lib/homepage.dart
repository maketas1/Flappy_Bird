import 'dart:async';

import 'package:flutter/material.dart';
import 'package:proyecto_flutter/barrier.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double birdY = 0;
  double initialHeight = 0;
  double height = 0;
  bool gameHasStarted = false;
  double time = 0;
  double heightTime = 0;
  double barrierXOne = 2;
  double barrierXTwo = 2 + 1.5;
  double barrierWidth = 0.5;
  List<List<double>> barrierHeight = [
    [0.6, 0.4],
    [0.4, 0.6]
  ];
  bool gameHasEnded = false;
  int score = 0;
  double velocity = 0;

  void jump() {
    setState(() {
      time = 0;
      initialHeight = birdY;
    });
  }

  void startGame() {
    velocity = 2.8;
    gameHasStarted = true;
    Timer.periodic(Duration(milliseconds: 60), (timer) {
      time += 0.04;
      heightTime = -4.9 * time * time + velocity * time;
      setState(() {
        birdY = initialHeight - heightTime;
        barrierXOne -= 0.05;
        barrierXTwo -= 0.05;
      });
      if (birdY > 1 || birdY < -1) {
        timer.cancel();
        endGame();
      }
      if (barrierXOne < -1.5) {
        barrierXOne += 3.5;
        score++;
      }
      if (barrierXTwo < -1.5) {
        barrierXTwo += 3.5;
        score++;
      }
      if (birdY + 0.1 > 1 - barrierHeight[0][0] &&
          (barrierXOne < 0.2 && barrierXOne > -0.2 ||
              barrierXTwo < 0.2 && barrierXTwo > -0.2)) {
        timer.cancel();
        endGame();
      }
    });
  }

  void endGame() {
    gameHasEnded = true;
    showDialog(
      context: context,
      barrierDismissible: false, 
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.brown,
          title: Center(
            child: Text(
              "GAME OVER",
              style: TextStyle(color: Colors.white),
            ),
          ),
          actions: [
            GestureDetector(
              onTap: resetGame,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Container(
                  padding: EdgeInsets.all(7),
                  color: Colors.white,
                  child: Text(
                    'PLAY AGAIN',
                    style: TextStyle(color: Colors.brown),
                  ),
                ),
              ),
            )
          ],
        );
      }
    );
  }

  void resetGame() {
    Navigator.pop(context);
    setState(() {
        gameHasEnded = false;
        birdY = 0;
        time = 0;
        initialHeight = 0;
        barrierXOne = 2;
        barrierXTwo = 2 + 1.5;
        score = 0;
        gameHasStarted = false;
        velocity = 0;
      });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (gameHasStarted) {
          jump();
        } else {
          startGame();
        }
      },
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  AnimatedContainer(
                    alignment: Alignment(0, birdY),
                    duration: Duration(milliseconds: 0),
                    color: Colors.blue,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('lib/images/bird.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment(0, -0.3),
                    child: gameHasStarted
                        ? Text('')
                        : Text(
                            'Toca para jugar',
                            style: TextStyle(fontSize: 20),
                          ),
                  ),
                  AnimatedContainer(
                    duration: Duration(milliseconds: 0),
                    child: MyBarrier(
                      barrierX: barrierXOne,
                      barrierWidth: barrierWidth,
                      barrierHeight: barrierHeight[0][0],
                      isThisButtomBarrier: false,
                    )
                  ),
                  AnimatedContainer(
                    duration: Duration(milliseconds: 0),
                    child: MyBarrier(
                      barrierX: barrierXOne,
                      barrierWidth: barrierWidth,
                      barrierHeight: barrierHeight[0][1],
                      isThisButtomBarrier: true,
                    )
                  ),
                  AnimatedContainer(
                    duration: Duration(milliseconds: 0),
                    child: MyBarrier(
                      barrierX: barrierXTwo,
                      barrierWidth: barrierWidth,
                      barrierHeight: barrierHeight[1][0],
                      isThisButtomBarrier: false,
                    )
                  ),
                  AnimatedContainer(
                    duration: Duration(milliseconds: 0),
                    child: MyBarrier(
                      barrierX: barrierXTwo,
                      barrierWidth: barrierWidth,
                      barrierHeight: barrierHeight[1][1],
                      isThisButtomBarrier: true,
                    )
                  ),
                ],
              ),
            ),
            Container(
              height: 15,
              color: Colors.green,
            ),
            Expanded(
              child: Container(
                color: Colors.brown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Puntuación',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        SizedBox(height: 20),
                        Text(
                          '$score',
                          style: TextStyle(color: Colors.white, fontSize: 35),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
