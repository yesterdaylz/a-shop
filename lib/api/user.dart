import 'package:a_shop/constants/index.dart';
import 'package:a_shop/utils/DioRequest.dart';
import 'package:a_shop/viewmodels/user.dart';

Future<UserInfo> loginApi(Map<String, dynamic> data) async {
  // 返回请求
  return UserInfo.fromJSON(
    await dioRequest.post(HttpConstants.LOGIN, data: data),
  );
}