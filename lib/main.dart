import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Placar Digital'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
 

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

  int _counterA = 0;
  int _counterB = 0;

  String _win()
  {
    if(_counterA > _counterB){
      return "Time A Venceu ! ";
    }
    if(_counterA < _counterB){
      return "Time B venceu !";
    }
    else{
      return "Jogo empatado !";
    }
  }


class _MyHomePageState extends State<MyHomePage> {


  void _incrementCounterA() => setState(() => _counterA++);
  void _incrementCounterB() => setState(() => _counterB++);
  void _resetAllCounters() => setState(() {
    _counterA = 0;
    _counterB = 0;
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
       
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Column(
                  children: [
                    const Text(
                      'Time A'
                    ),
                    Text(
                     '$_counterA',
                    ),
                  FloatingActionButton(
                      onPressed: _incrementCounterA,
                      tooltip: 'Ponto Time A',
                      child: const Text('A+'),
                      ),
                  ],                
                ),
                  
                Column(
                  children: [
                  const Text(
                      'Time B'
                    ),
                    Text(
                     '$_counterB',
                    ),
                    FloatingActionButton(
                      onPressed: _incrementCounterB,
                      tooltip: 'Ponto Time B',
                      child: const Text('B+'),
                      ),
                  ],                
                ),
              ],
            ),


            FloatingActionButton(
                      onPressed: _resetAllCounters,
                      child: Text('Reset')
                      ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Tela2()),
          );
        },
        child: const Icon(Icons.arrow_forward),
      ),
      );
    
  }
}


class Tela2 extends StatelessWidget {
  const Tela2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text ('Tela 2')),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.pop(context);
          },
          
          icon: Icon(Icons.arrow_back),
          label: Text(_win()),
        ),

      ),
    );
    }
  }