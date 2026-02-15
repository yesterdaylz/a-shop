import 'package:flutter/material.dart';

class Ahot extends StatefulWidget {
  const Ahot({super.key});

  @override
  State<Ahot> createState() => _AhotState();
}

class _AhotState extends State<Ahot> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      alignment: Alignment.center,
      color:Colors.blue,
      child:Text("爆款推荐",style: TextStyle(color: Colors.amber),)
    );
  }
}