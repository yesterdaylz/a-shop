import 'package:a_shop/components/Home/ACategory.dart';
import 'package:a_shop/components/Home/AHot.dart';
import 'package:a_shop/components/Home/AMoreList.dart';
import 'package:a_shop/components/Home/ASlider.dart';
import 'package:a_shop/components/Home/ASuggestion.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeState();
}

class _HomeState extends State<HomeView> {
  //获取滑动容器内容
  List<Widget> _getScrollChildren(){
    return [
      //轮播图
      SliverToBoxAdapter(child: Aslider()),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      //分类
      SliverToBoxAdapter(child: Acategory()),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: Asuggestion()),
       SliverToBoxAdapter(child: SizedBox(height: 10)),
      //推荐
      SliverToBoxAdapter(child:Padding(
        padding: EdgeInsets.symmetric(horizontal:10 ),
        child: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(child: Ahot()),
          SizedBox(width: 10),
          Expanded(child: Ahot()),
        ],
      ))
        ),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
        Amorelist()

    ];
  }
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: _getScrollChildren(),
    );
  }
}