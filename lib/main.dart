import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:totelx_counterapp/provider/counter_provider.dart';
import 'package:totelx_counterapp/screen/homeScreen.dart';

void main() {
  runApp(
    ChangeNotifierProvider
    (create: (context) => CounterProvider(),
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:homeScreen(),
    );
  }
}
