import 'package:a_shop/constants/index.dart';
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
        handle.reject(error);
      }
    ));
   
  }
   Future<dynamic> get(String url,{Map<String,dynamic>? params}){
      return _handleResponse(_dio.get(url, queryParameters: params));
    }
  //进一步处理返回结果
  Future<dynamic> _handleResponse(Future<Response<dynamic>> task)async{
    Response<dynamic> res = await task;
    final data = res.data as Map<String,dynamic>;
    try {
      if(data["code"] == GlobalConstants.SUCESS_CODE){
      return data["result"];
    }
    throw Exception(data["msg"]??"加载结果异常");
    } catch (e) {
      throw Exception(e);
      
    }
    
    
  }

}
final dioRequest =Diorequest();