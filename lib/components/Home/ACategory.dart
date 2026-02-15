import 'package:flutter/material.dart';

class Acategory extends StatefulWidget {
  const Acategory({super.key});

  @override
  State<Acategory> createState() => _AcategoryState();
}

class _AcategoryState extends State<Acategory> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (BuildContext context,int index){
        return Container(
          width: 80,
          height: 100,
          alignment: Alignment.center,
          margin: EdgeInsets.symmetric(horizontal: 10),
          color: Colors.blue,
          child: Text("分类",style: TextStyle(color: Colors.amber),),
        );

      }),
    );
  }
}