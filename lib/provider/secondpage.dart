import 'package:exammodule2/provider/counterfunction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {

    final counter = Provider.of<CounterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Text('Counter : ${counter.count}',style: TextStyle(fontSize: 30)),
      ),
    );
  }
}
