import 'package:dio/dio.dart';

class DioHelper{
  static late Dio dio; // late: يعني راح اهيأ المتغير قبل استخدمه بس مو الحين 

  static init(){ //سويتها عشان لما استدعيها تعرف لي ال dioHelper
    dio = Dio(  //خزنت الكونستركترز داخل المتغير 
      BaseOptions(
        baseUrl: 'https://newsapi.org/',
        receiveDataWhenStatusError: true, //يستلم البيانات حتى لو فيه خطأ بالداتا لما كانت راجعه
      )
    );
  }

  //انا ضامنه انبيكون عندي اوبجيكت من dioHelper 
  //طيب ليه؟ لاني استدعيت الداله init اول ما فتحت الابلكيشن
  
  static Future<Response> getData({
    required String url,
    required Map<String,dynamic> query, //لان الداتا عباررة عن Key & value
    // if just Map = <dynamic,dynamic>
}) async {
     return await dio.get(
      url, queryParameters: query
      );
  }


  
}