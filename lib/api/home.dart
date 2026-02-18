//封装api,返回业务测要的数据结构
import 'package:a_shop/constants/index.dart';
import 'package:a_shop/utils/DioRequest.dart';
import 'package:a_shop/viewmodels/home.dart';

//获取轮播图列表
Future<List<BannerItem>> getBannnerListApi()async{
  //返回请求
  return ((await dioRequest.get(HttpConstants.BANNER_LIST)) as List).map((item){
    return BannerItem.formJSON(item as Map<String,dynamic>);
  }).toList();
}
//获取分类列表
Future<List<CategoryItem>> getCategoryListApi()async{
  return ((await dioRequest.get(HttpConstants.CATEGORY_LIST)) as List).map((item){
    return CategoryItem.formJSON(item as Map<String,dynamic>);
  }).toList();
}
//获取特惠推荐列表
Future<SpecialRecommendResult> getSpecialRecommendListApi()async{   
  return SpecialRecommendResult.formJSON(
    await dioRequest.get(HttpConstants.PRODUCT_LIST),
    );

}
// 热榜推荐
Future<SpecialRecommendResult> getInVogueListAPI() async {
  return SpecialRecommendResult.formJSON(
    await dioRequest.get(HttpConstants.IN_VOGUE_LIST),
  );
}
 
// 一站式推荐
Future<SpecialRecommendResult> getOneStopListAPI() async {
  // 返回请求
  return SpecialRecommendResult.formJSON(
    await dioRequest.get(HttpConstants.ONE_STOP_LIST),
  );
}
// 推荐列表
Future<List<GoodDetailItem>> getRecommendListAPI(
  Map<String, dynamic> params,
) async {
  // 返回请求
  return ((await dioRequest.get(HttpConstants.RECOMMEND_LIST, params: params))
          as List)
      .map((item) {
        return GoodDetailItem.formJSON(item as Map<String, dynamic>);
      })
      .toList();
}
