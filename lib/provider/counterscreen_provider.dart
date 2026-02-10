import 'package:exammodule2/provider/secondpage.dart';
import 'package:exammodule2/provider/themeprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'counterfunction_provider.dart';

class CounterscreenProvider extends StatelessWidget {
  const CounterscreenProvider({super.key});


  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        //backgroundColor: Colors.blue,
        title: Text('Counter App'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            themeProvider.toggletheme();
          },
              icon: Icon(
                  themeProvider.isdark? Icons.dark_mode : Icons.light_mode
              )
          )
        ],
      ),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter', style: TextStyle(fontSize: 30)),
            Text('${counter.count}', style: TextStyle(fontSize: 30)),
            SizedBox(height: 30),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>SecondPage()));
            }, child: Text('Second page'))
            
            
            
          ],
        ),
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            onPressed: () {
              counter.increment();
            },
            child: Icon(Icons.add),
          ),

          FloatingActionButton(
            onPressed: () {
              counter.decrement();
            },
            child: Icon(Icons.remove),
          ),

          FloatingActionButton(
            onPressed: () {
              counter.reset();
            },
            child: Icon(Icons.refresh)
          )
        ],

      ),
    );
  }
}
