import 'package:a_shop/viewmodels/home.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class Aslider extends StatefulWidget {
  final List<BannerItem> bannerList;
  const Aslider({super.key,required this.bannerList});

  @override
  State<Aslider> createState() => _AsliderState();
}

class _AsliderState extends State<Aslider> {
  Widget _getSlider(){
    final double screenWidth = MediaQuery.of(context).size.width;
    
    return CarouselSlider(items: List.generate(widget.bannerList.length, (int index){
      return Image.network(widget.bannerList[index].imgUrl,
      fit: BoxFit.cover,
      width: screenWidth,
      );

    }), options: CarouselOptions(
      height:300,
      viewportFraction: 1,
      autoPlay: true,
      autoPlayInterval: Duration(seconds: 2)));
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _getSlider()

      ],
    );
    // return Container(
    //   height: 300,
    //   alignment: Alignment.center,
    //   color: Colors.blue,
    //   child: Text("轮播图",style: TextStyle(color: Colors.amber),),);
  }
}