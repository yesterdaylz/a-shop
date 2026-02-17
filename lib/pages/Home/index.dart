import 'package:a_shop/api/home.dart';
import 'package:a_shop/components/Home/ACategory.dart';
import 'package:a_shop/components/Home/AHot.dart';
import 'package:a_shop/components/Home/AMoreList.dart';
import 'package:a_shop/components/Home/ASlider.dart';
import 'package:a_shop/components/Home/ASuggestion.dart';
import 'package:a_shop/viewmodels/home.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeState();
}

class _HomeState extends State<HomeView> {
  List<CategoryItem> _categoryList = [];
  List<BannerItem> _bannerList = [

  //   BannerItem(id: "1",
  //   imgUrl: "https://tse4-mm.cn.bing.net/th/id/OIP-C.JQ6iiaJJeTy4vVMAHnLKegAAAA?w=203&h=219&c=7&r=0&o=7&dpr=1.5&pid=1.7&rm=3"
  // ),
  //  BannerItem(id: "1",
  //   imgUrl: "https://tse2-mm.cn.bing.net/th/id/OIP-C.wwmOvFnoJlEEIIbbdydohgHaFj?w=203&h=152&c=7&r=0&o=7&dpr=1.5&pid=1.7&rm=3"
  // ),
  //  BannerItem(id: "1",
  //   imgUrl: "https://tse4-mm.cn.bing.net/th/id/OIP-C.AFOUvZ4WU0xdTcMzKm722QHaGh?w=203&h=179&c=7&r=0&o=7&dpr=1.5&pid=1.7&rm=3")
  

  ];
  //获取滑动容器内容
  List<Widget> _getScrollChildren(){
    return [
      //轮播图
      SliverToBoxAdapter(child: Aslider(bannerList: _bannerList)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      //分类
      SliverToBoxAdapter(child: Acategory(categoryList: _categoryList,)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: Asuggestion(specialRecommendResult: _specialRecommendResult,)),
       SliverToBoxAdapter(child: SizedBox(height: 10)),
      //推荐
      SliverToBoxAdapter(child:Padding(
        padding: EdgeInsets.symmetric(horizontal:10 ),
        child: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(
                child: Ahot(result: _inVogueResult, type: "hot"),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Ahot(result: _oneStopResult, type: "step"),
              ),
        ],
      ))
        ),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
        Amorelist(recommendList: _recommendList)

    ];
  }
  //特惠推荐
  SpecialRecommendResult _specialRecommendResult = SpecialRecommendResult(
    id: "", 
    title: "", 
    subTypes: []);
  // 热榜推荐
  SpecialRecommendResult _inVogueResult = SpecialRecommendResult(
    id: "",
    title: "",
    subTypes: [],
  );
  //一站式推荐
  SpecialRecommendResult _oneStopResult = SpecialRecommendResult(
    id: "",
    title: "",
    subTypes: [],
  );
  // 推荐列表
  List<GoodDetailItem> _recommendList = [];
 
  // 获取推荐列表
  void _getRecommendList() async {
    _recommendList = await getRecommendListAPI({"limit": 10});
    setState(() {});
  }
 
// 获取热榜推荐列表
  void _getInVogueList() async {
    _inVogueResult = await getInVogueListAPI();
    setState(() {});
  }
 
  // 获取一站式推荐列表
  void _getOneStopList() async {
    _oneStopResult = await getOneStopListAPI();
    setState(() {});
  }
  @override
  void initState() {
    super.initState();
    _getBannerList();
    _getCategoryList();
    _getProductList();
    _getInVogueList();
    _getOneStopList();
    _getRecommendList();

  }
  //获取轮播图列表
  void _getBannerList()async{
     _bannerList = await getBannnerListApi();
     setState(() {});
  }
  //获取分类列表
  void _getCategoryList()async{
      _categoryList = await getCategoryListApi();
      setState(() {});
    }
  //获取特惠推荐列表
  void _getProductList()async{
    _specialRecommendResult = await getSpecialRecommendListApi();
    setState(() {});
  }
  
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: _getScrollChildren(),
    );
  }
}