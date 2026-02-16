//封装api,返回业务测要的数据结构
import 'package:a_shop/constants/index.dart';
import 'package:a_shop/utils/DioRequest.dart';
import 'package:a_shop/viewmodels/home.dart';

Future<List<BannerItem>> getBannnerListApi()async{
  //返回请求
  return ((await dioRequest.get(HttpConstants.BANNER_LIST)) as List).map((item){
    return BannerItem.formJSON(item as Map<String,dynamic>);

  }).toList();
}