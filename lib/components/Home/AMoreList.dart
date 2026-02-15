import 'package:flutter/material.dart';

class Amorelist extends StatefulWidget {
  const Amorelist({super.key});

  @override
  State<Amorelist> createState() => _AmorelistState();
}

class _AmorelistState extends State<Amorelist> {
  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      //两列网格
      gridDelegate: 
      SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10
        ), 
      itemBuilder: (BuildContext context,int index){
        return Container(
          alignment: Alignment.center,
          color: Colors.blue,
          child: Text("商品",style: TextStyle(color: Colors.amber)
        ));

      }
      );
  }
}