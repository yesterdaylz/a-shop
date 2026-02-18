import 'package:a_shop/api/user.dart';
import 'package:a_shop/pages/Cart/index.dart';
import 'package:a_shop/pages/Category/index.dart';
import 'package:a_shop/pages/Home/index.dart';
import 'package:a_shop/pages/Mine/index.dart';
import 'package:a_shop/stores/TokenManager.dart';
import 'package:a_shop/stores/UserController.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/utils.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  //根据数据渲染导航，导航一般固定
  final List<Map<String,String>> _tabList = [{
    "icon": "lib/assets/ic_public_home_normal.png",
    "active_icon": "lib/assets/ic_public_home_active.png",
    "text": "首页",
  },
  {
    "icon": "lib/assets/ic_public_pro_normal.png",
    "active_icon": "lib/assets/ic_public_pro_active.png",
    "text": "分类",
  },
  {
    "icon": "lib/assets/ic_public_cart_normal.png",
    "active_icon": "lib/assets/ic_public_cart_active.png",
    "text": "购物车",
  },
  {
    "icon": "lib/assets/ic_public_my_normal.png",
    "active_icon": "lib/assets/ic_public_my_active.png",
    "text": "我的",
  }
    
  ];
  int _currentIndex = 0;
  List<BottomNavigationBarItem> _getTabBarWidget(){
    return List.generate(_tabList.length, (int index){
      return BottomNavigationBarItem(
        icon: Image.asset(_tabList[index]["icon"]!,
          height: 30,
          width: 30,),
        activeIcon: Image.asset(_tabList[index]["active_icon"]!,
          height: 30,
          width: 30,),
          label: _tabList[index]["text"]
        );
    });
  }
  List<Widget> _getChildren(){
    return [HomeView(),CategorytView(),CartView(),MineView()];
  }
  @override
  void initState() {
    super.initState();
    _initUser();
  }
  final UserController _userController = Get.put(UserController());
  void _initUser()async{
    await tokenManager.init();
    if(tokenManager.getToken().isNotEmpty){
      _userController.updateUserInfo(await getUserInfoApi());
    }
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(
        index: _currentIndex,
        children: _getChildren()
      )) ,
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        onTap: (int index){
          _currentIndex = index;
          setState(() {});
        } ,
        currentIndex: _currentIndex,
        items: _getTabBarWidget()),
    );
  }
}