import 'package:counter_remix/main_screen.dart';
import 'package:flutter/material.dart';

class CounterRemixApp extends StatelessWidget {
  const CounterRemixApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainScreen(title: 'CounterRemix'),
      debugShowCheckedModeBanner: false,
    );
  }
}
