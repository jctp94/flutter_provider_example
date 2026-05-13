import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => GuessGameState(),
      child: const MaterialApp(
        home: GuessGameWidget(),
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}

class GuessGameWidget extends StatefulWidget {
  const GuessGameWidget({super.key});

  @override
  State<GuessGameWidget> createState() => _GuessGameWidgetState();
}

class _GuessGameWidgetState extends State<GuessGameWidget> {
  // var _random = Random().nextInt(101);
  // var _message = "";
  // var _counter = 0;
  // var _finished = false;

  final _controller = TextEditingController();

  void _play() {
    var state = context.read<GuessGameState>();
    print(state.random);
    final guess = int.tryParse(_controller.text);
    if (guess != null) {
        if (guess >= 0 && guess <= 100) {
          state.counter++;
          if (guess > state.random) {
            state.message = "$guess is bigger";
          } else if (guess <  state.random) {
            state.message = "$guess is smaller";
          } else {
            state.message = "$guess is the winning number";
            state.finished = true;
          }
        } else {
          state.message = "Number out of bounds";
        }
      } else {
        state.message = "Invalid input";
      }
    _controller.clear();
  }

  void newGame(){
    var state = context.read<GuessGameState>();
    state.finished = false;
    state.counter = 0;
    state.random = Random().nextInt(101);
    state.message = "";
  }

  @override
  Widget build(BuildContext context) {
    var state = context.watch<GuessGameState>();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: newGame,
        child: Icon(Icons.refresh),
      ),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Guess Game", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            SizedBox(
              width: 150,
              height: 150,
              child: Image.asset("assets/images/guessGame.png"),
            ),
            Text("Enter a number 0...100"),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.numberWithOptions(),
              enabled: !state.finished,
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: state.finished ? null : _play, child: Text("Play!")),
            ),
            SizedBox(
              width: double.infinity,
              child: Text("Message: ${state.message}", textAlign: TextAlign.start, style: TextStyle(color: state.finished ? Colors.green : Colors.black),),
            ),
            SizedBox(width: double.infinity, child: Text("Counter: ${state.counter}")),
          ],
        ),
      ),
    );
  }
}


class GuessGameState extends ChangeNotifier {
  var _random = Random().nextInt(101);
  var _message = "";
  var _counter = 0;
  var _finished = false;

  //getters
  String get message => _message;
  int get counter => _counter;
  bool get finished => _finished;
  int get random => _random;

  //setters
  set message(String newValue){
    _message = newValue;
    notifyListeners();
  }

  set counter(int newValue){
    _counter = newValue;
    notifyListeners();
  }

  void newRandom(){
    _random = Random().nextInt(101);
    notifyListeners();
  }

  set random(int newValue){
    _random = newValue;
    notifyListeners();
  }

  set finished(bool newValue){
    _finished = newValue;
    notifyListeners();
  }
}