import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/news_layout.dart';
import 'package:news_app/network/local/cache_helper.dart';
import 'package:news_app/network/remote/dio_helper.dart';
import 'package:news_app/shared/bloc_observer.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:news_app/layout/news_app/cubit/cubit.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';

void main() async {

  //يتاكد ان كل حاجة هنا في الميثود خلصت وبعدها يفتح الابلكيشن
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = MyBlocObserver();
  DioHelper.init(); //يدخل داخله ويكريت
  await CacheHelper.init();

  bool isLight = CacheHelper.getBool(key: 'isLight') ?? true; //يجيب القيمة من الشاريد بريفرينس قبل يشتغل التطبيق

  runApp(MyApp(isLight)); //عشان بنستخدم قيمته مباشرة أول ما يفتح التطبيق

}

class MyApp extends StatelessWidget{

  final bool isLight;

  MyApp(this.isLight);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NewsCubit>(
      create: (BuildContext context) => NewsCubit()..changeMode(fromShared: isLight)..getBusiness(),
      child:  BlocConsumer<NewsCubit, NewsStates>(
       listener: (BuildContext context, state) => {},
        
      builder: (BuildContext context, state) { 
        return 
       MaterialApp(
        
        debugShowCheckedModeBanner: false,
        home: NewsLayout(),
        theme: ThemeData(
            primaryColor: Colors.deepOrange,
            brightness: Brightness.light,
            textTheme: TextTheme(
            bodyMedium: TextStyle(
              fontSize: 16,
            )
          ),
           // primarySwatch: Colors.deepOrange,  //هذي الخاصية تخليني اختار اللون الاساسي للتطبيق انا هنا كنت بحطها لاني بلون زر الفلوتنق لكن ايضا فيه خاصيى اخرى خاصة بالفلوتنق
          floatingActionButtonTheme: FloatingActionButtonThemeData( //هنا لو مثلا ابغى اوحد ازرار الفلوتنق بالتطبيق حقي
            backgroundColor: Colors.deepOrange,
          ),
           scaffoldBackgroundColor: Colors.white,
           
          appBarTheme: AppBarTheme(
            scrolledUnderElevation: 0, //يمنع تغير لون الاب بار عند التمرير ، قبل ما احطها لما امرر يتغير لونها شوي 
             backgroundColor: Colors.white,  // يثبت خلفية بيضاء
            titleTextStyle: TextStyle(
              color: Colors.deepOrange,
              fontSize: 20,
              
            ),
              // color: Colors.white,
             systemOverlayStyle: SystemUiOverlayStyle(  //  لون الخلفية والايقونات 
                statusBarColor: Colors.white,
                statusBarIconBrightness: Brightness.dark,
             ),
            // elevation: 0,
            iconTheme: IconThemeData( //ايقونات ال appBar
              color: Colors.deepOrange,
            ),
          ),
         bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.deepOrange,
          elevation: 20,
         ),
        
         inputDecorationTheme: InputDecorationTheme(
          labelStyle: TextStyle(
            color: Colors.deepOrange
          ),
          prefixIconColor: Colors.deepOrange,
    enabledBorder: OutlineInputBorder(
      
      borderSide: BorderSide(color: Colors.deepOrange),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.deepOrange, width: 2),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
  ),
        
        ),
        darkTheme: ThemeData(
           primaryColor: Colors.deepOrange,
           brightness: Brightness.dark,
          textTheme: TextTheme(
            bodyMedium: TextStyle(
              color: Colors.white,
              fontSize: 16,
            )
          ),
          floatingActionButtonTheme: FloatingActionButtonThemeData( //هنا لو مثلا ابغى اوحد ازرار الفلوتنق بالتطبيق حقي
            backgroundColor: Colors.deepOrange,
          ),
          scaffoldBackgroundColor: HexColor('333739'),
          appBarTheme: AppBarTheme(
            actionsIconTheme: IconThemeData(
              color: Colors.deepOrange,
            ),
            scrolledUnderElevation: 0,
             backgroundColor: HexColor('333739'),
            titleTextStyle: TextStyle(
              color: Colors.deepOrange,
              fontSize: 20,
            ),
             // color: HexColor('333739'),
            // systemOverlayStyle: SystemUiOverlayStyle(  //  لون الخلفية والايقونات 
            //    statusBarColor: Colors.white,
            //     statusBarIconBrightness: Brightness.light,
            //  ),
            // elevation: 0,
            iconTheme: IconThemeData( //ايقونات ال appBar
              color: Colors.grey[300],
            ),
          ),
         bottomNavigationBarTheme: BottomNavigationBarThemeData(
        
         unselectedItemColor: Colors.white,
          backgroundColor: HexColor('333739'),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.deepOrange,
          elevation: 20,
          unselectedIconTheme: IconThemeData(
            color: Colors.grey[300],
          )
         ),

          inputDecorationTheme: InputDecorationTheme(
            prefixIconColor: Colors.grey,
            labelStyle: TextStyle(
              color: Colors.grey
            ),
            
            // outlineBorder: BorderSide(
            //   color: Colors.deepOrange
            // )
    enabledBorder: OutlineInputBorder(
       
      borderSide: BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),

    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey, width: 2),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),


  ),

        ),

        
        themeMode: NewsCubit.get(context).isLight? ThemeMode.light : ThemeMode.dark,
          
        );
       },
      
      )
        
      
    );
  }
}

      
  



// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:news_app/layout/news_app/news_layout.dart';
// import 'package:news_app/network/remote/dio_helper.dart';
// import 'package:news_app/shared/bloc_observer.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:news_app/layout/news_app/cubit/cubit.dart';
// import 'package:news_app/layout/news_app/cubit/states.dart';

// void main() {
//   Bloc.observer = MyBlocObserver();
//   DioHelper.init(); //يدخل داخله ويكريت
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider<NewsCubit>(
//       create: (BuildContext context) => NewsCubit(),
//       child:  BlocConsumer<NewsCubit, NewsStates>(
//        listener: (BuildContext context, state) => {},
        
//       builder: (BuildContext context, state) { 
//         return 
//        },
      
//       )
        
      
//     );
//   }
// }




//الملاحظات: 
// اي ودجت بيتغير نلفه ب blocBuilder
//ما احط لون في ال TextThem .. اكتفي بال Brightness
