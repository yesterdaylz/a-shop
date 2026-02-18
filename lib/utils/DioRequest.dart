import 'package:a_shop/constants/index.dart';
import 'package:a_shop/stores/TokenManager.dart';
import 'package:dio/dio.dart';

class Diorequest {
  final _dio = Dio();
  Diorequest(){
    _dio.options..baseUrl = GlobalConstants.BASE_URL
    ..connectTimeout = Duration(seconds: GlobalConstants.TIME_OUT)
    ..sendTimeout = Duration(seconds: GlobalConstants.TIME_OUT)
    ..receiveTimeout = Duration(seconds: GlobalConstants.TIME_OUT);
    _addIntercepter();

  }
  void _addIntercepter(){
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (requst,handle){
        //注入token
        if(tokenManager.getToken().isNotEmpty){
          requst.headers = {
            "Authorization": "Bearer ${tokenManager.getToken()}",
          };
        }
        handle.next(requst);
      },  
      onResponse: (response,handle){
        if(response.statusCode!>=200 && response.statusCode! <300){
          handle.next(response);
          return;
        }
        handle.reject(DioException(requestOptions: response.requestOptions));
        
      },
      onError: (error,handle){
        //handle.reject(error);
        handle.reject(DioException(requestOptions: error.requestOptions,
        message: error.response?.data["msg"]??"",));
      }
    ));
   
  }
   Future<dynamic> get(String url,{Map<String,dynamic>? params}){
      return _handleResponse(_dio.get(url, queryParameters: params));
    }
    Future<dynamic> post(String url,{Map<String,dynamic>? data}) {
      return _handleResponse(_dio.post(url, data: data));
    }
  //进一步处理返回结果
  Future<dynamic>   _handleResponse(Future<Response<dynamic>> task)async{
    Response<dynamic> res = await task;
    final data = res.data as Map<String,dynamic>;
    try {
      if(data["code"] == GlobalConstants.SUCESS_CODE){
      return data["result"];
    }
    //throw Exception(data["msg"]??"加载结果异常");
    throw DioException(requestOptions: res.requestOptions,
    message: data["msg"]??"加载数据失败",);
    } catch (e) {
      //throw Exception(e);
      rethrow;//不改变原来抛出的异常类型
      
    }
    
    
  }

}
final dioRequest =Diorequest();