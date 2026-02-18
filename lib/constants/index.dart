//全局常量
class GlobalConstants{
  static const String BASE_URL ="https://meikou-api.itheima.net";//基础地址
  static const int TIME_OUT =10;//超时时间
  static const String SUCESS_CODE ="1";//成功状态
  static const String TOKEN_KEY = "a_shop_token";
}
//请求接口常量
class HttpConstants{
  static const String BANNER_LIST = "/home/banner";
  static const String CATEGORY_LIST = "/home/category/head";
  static const String PRODUCT_LIST = "/hot/preference";
   static const String IN_VOGUE_LIST = "/hot/inVogue"; 
   static const String ONE_STOP_LIST = "/hot/oneStop"; 
   static const String RECOMMEND_LIST = "/home/recommend";
   static const String GUESS_LIST = "/home/goods/guessLike";
   static const String LOGIN = "/login";   
   static const String USER_PROFILE = "/member/profile";
}