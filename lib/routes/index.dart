import 'package:a_shop/pages/Login/index.dart';
import 'package:a_shop/pages/Main/index.dart';
import 'package:flutter/material.dart';
//返回App根级组件
Widget getRootWidge(){
  return MaterialApp(
    initialRoute: "/",
    routes: getRoutes(),
  );
}
//返回路由配置
Map<String, Widget Function(BuildContext)> getRoutes(){
  return {
    "/":(context)=> MainPage(),//主页路由
    "/login" :(context) => LoginPage(),//登录路由
  };


}
