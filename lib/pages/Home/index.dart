import 'package:a_shop/api/home.dart';
import 'package:a_shop/components/Home/ACategory.dart';
import 'package:a_shop/components/Home/AHot.dart';
import 'package:a_shop/components/Home/AMoreList.dart';
import 'package:a_shop/components/Home/ASlider.dart';
import 'package:a_shop/components/Home/ASuggestion.dart';
import 'package:a_shop/utils/ToastUtils.dart';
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
  int _page = 1;
  bool _isLoading = false;//是否正在加载数据
  bool _hasMore = true;//是否还有下一页
  // 获取推荐列表
  Future<void> _getRecommendList() async {
    if (_isLoading || !_hasMore) {
      return;
    }
    _isLoading = true;
    int requestLimit = _page * 8;
    _recommendList = await getRecommendListAPI({"limit": requestLimit});
    _isLoading = false;
    setState(() {});
      if (_recommendList.length < requestLimit) {
        _hasMore = false;
        return;
      }
    _page++;
  }
 
// 获取热榜推荐列表
  Future<void> _getInVogueList() async {
    _inVogueResult = await getInVogueListAPI();
  }
 
  // 获取一站式推荐列表
  Future<void> _getOneStopList() async {
    _oneStopResult = await getOneStopListAPI();
  }
  @override
  void initState() {
    super.initState();
    //  _getBannerList();
    //  _getCategoryList();
    //  _getProductList();
    //  _getInVogueList();
    //  _getOneStopList();
    //  _getRecommendList();
    _registerEvent();
    Future.microtask((){
      _paddingTop = 100;
      setState(() {});
      _key.currentState?.show();
      }
    );
    

  }
  void _registerEvent() {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 50) {
        _getRecommendList();
      }
    });
  }
  //获取轮播图列表
  Future<void> _getBannerList()async{
     _bannerList = await getBannnerListApi();
  }
  //获取分类列表
  Future<void> _getCategoryList()async{
      _categoryList = await getCategoryListApi();
    }
  //获取特惠推荐列表
  Future<void> _getProductList()async{
    _specialRecommendResult = await getSpecialRecommendListApi();
  }
  Future<void> _onRefresh() async {
    _page = 1;
    _isLoading = false;
    _hasMore = true;  
    await _getBannerList();
    await _getCategoryList();
    await _getProductList();
    await _getInVogueList();
    await _getOneStopList();
    await _getRecommendList();
    Toastutils.showToast(context, "刷新成功");
    _paddingTop = 0;
    setState(() {});
  }
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<RefreshIndicatorState> _key = GlobalKey<RefreshIndicatorState>();
  double _paddingTop = 0;
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: _key,
      onRefresh: _onRefresh, 
    child: AnimatedContainer(
      padding: EdgeInsets.only(top: _paddingTop),
      duration:  Duration(milliseconds: 300),
     child:
     CustomScrollView(
      controller: _scrollController,//设置滚动控制器
      slivers: _getScrollChildren(),
    ))
    );
  }
}