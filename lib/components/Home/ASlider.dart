import 'package:flutter/material.dart';

class Aslider extends StatefulWidget {
  const Aslider({super.key});

  @override
  State<Aslider> createState() => _AsliderState();
}

class _AsliderState extends State<Aslider> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      alignment: Alignment.center,
      color: Colors.blue,
      child: Text("轮播图",style: TextStyle(color: Colors.amber),),);
  }
}