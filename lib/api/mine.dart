import 'package:a_shop/constants/index.dart';
import 'package:a_shop/utils/DioRequest.dart';
import 'package:a_shop/viewmodels/home.dart';

Future<GoodsDetailItems> getGuessListApi(Map<String, dynamic> params) async {
  // 返回请求
  return GoodsDetailItems.formJSON(
    await dioRequest.get(HttpConstants.GUESS_LIST, params: params),
  );
}