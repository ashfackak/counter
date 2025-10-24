import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:totelx_counterapp/provider/counter_provider.dart';

class homeScreen extends StatelessWidget {
  const homeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter=Provider.of<CounterProvider>(context);
    return Scaffold(
      appBar: AppBar(centerTitle: true,
      backgroundColor: Colors.purple,
        title: Text('Counter app',
        style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('count:${counter.count}',style: TextStyle(
              fontSize: 30,fontWeight: FontWeight.bold,
            ),),
            SizedBox(height: 20,),
            AnimatedContainer(duration: Duration(milliseconds: 300),
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: counter.isyellow?Colors.yellow:Colors.grey,
              borderRadius: BorderRadius.circular(8),
            ),)
          ],
        ),
      
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: counter.decrement,
          child: Icon(Icons.remove),
          ),
          SizedBox(width: 10,),
          FloatingActionButton(onPressed: counter.reset,
          child: Icon(Icons.refresh),),
          SizedBox(width: 10,),
          FloatingActionButton(onPressed: counter.increment,
          child:Icon(Icons.add),)
        ],
      ),
    );
  }
}