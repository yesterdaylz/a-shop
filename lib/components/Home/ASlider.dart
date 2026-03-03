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
  CarouselSliderController  _controller =  CarouselSliderController();
  int _currentIndex = 0;
  Widget _getRearch(){
    return Positioned(
      top: 5,
      left: 0,
      right: 0,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.symmetric(horizontal: 40),
          height: 40,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(0, 0, 0, 0.4),
            borderRadius: BorderRadius.circular(25)
          ),
          child: Text("搜索...",
          style: TextStyle(color: Colors.white,fontSize: 16)),
        ),

        ),
    );

  }
  Widget _getSlider(){
    final double screenWidth = MediaQuery.of(context).size.width;
    
    return CarouselSlider(
      carouselController: _controller,
      items: List.generate(widget.bannerList.length, (int index){
      return Image.network(widget.bannerList[index].imgUrl,
      fit: BoxFit.cover,
      width: screenWidth,
      
      );

    }), options: CarouselOptions(
      height: 230,
      viewportFraction: 1,
      autoPlay: true,
      autoPlayInterval: Duration(seconds: 5),
      onPageChanged: (int index, reason){
        _currentIndex = index;
        setState(() {});
      }
      ));
  }
  Widget _getDots(){
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: SizedBox(
        height: 40,
        width:  double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,//主轴居中
          children: List.generate(widget.bannerList.length, (int index){
            return 
            GestureDetector(
              onTap: (){
                _controller.jumpToPage(index);
              },
              child: AnimatedContainer(
                duration: Duration(microseconds: 300),
              height: 6,
              width: index == _currentIndex? 40 : 20,
              margin: EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: index == _currentIndex ? Colors.white :Color.fromRGBO(0, 0, 0, 0.3),
                borderRadius: BorderRadius.circular(3)
              ),
            ) ,
            )
            ;
          }),
        ),
      ));
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _getSlider(),
        _getRearch(),
        _getDots()

      ],
    );
    // return Container(
    //   height: 300,
    //   alignment: Alignment.center,
    //   color: Colors.blue,
    //   child: Text("轮播图",style: TextStyle(color: Colors.amber),),);
  }
}