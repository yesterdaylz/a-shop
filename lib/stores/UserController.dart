import 'package:a_shop/viewmodels/user.dart';
import 'package:get/state_manager.dart';

class UserController extends GetxController{
  var user = UserInfo.fromJSON({}).obs;//user对象被监听
  updateUserInfo (UserInfo newUser){
    user.value = newUser;
  }


}