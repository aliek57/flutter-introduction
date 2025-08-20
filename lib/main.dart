import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // Colocar elementos estáticos aqui
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
      ),
      home: const MyHomePage(title: 'First Flutter Example'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  // Colocar elementos dinâmicos (usuário interage) aqui
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _total = 0;
  TextEditingController num = TextEditingController();

  void _incrementTotal() {
    int value = int.tryParse( num.text ) ?? 0;
    num.text = '';

    setState( () {
      _total += value;
    } );
  }

  void _onChangedExample( var value ) {
    print('$value');  // olhar saida do console
  }

  void _resetTotal() {
    setState( () => _total = 0 );
  }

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
          children: <Widget>[
            TextField(
              decoration: const InputDecoration(
                  label: Text('Value: '),
                  hintText: 'Insert a number'),
              controller: num,
              onChanged: _onChangedExample, // -> a cada alteração chamaria o método
            ),
            Text('Total: $_total',
              style: Theme.of(context).textTheme.headlineMedium
            ),
            TextButton(
                child: const Text('Reset') ,
                onPressed: _resetTotal,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementTotal,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}