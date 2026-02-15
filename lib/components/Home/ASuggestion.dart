import 'package:flutter/material.dart';

class Asuggestion extends StatefulWidget {
  const Asuggestion({super.key});

  @override
  State<Asuggestion> createState() => _AsuggestionState();
}

class _AsuggestionState extends State<Asuggestion> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Container(
      height: 300,
      alignment: Alignment.center,
      color:Colors.blue,
      child:Text("推荐",style: TextStyle(color: Colors.amber),)
    ));
  }
}