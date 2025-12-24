import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';
import 'package:news_app/modules/business/business.dart';
import 'package:news_app/modules/sciences/sciences.dart';
import 'package:news_app/modules/settings/settings.dart';
import 'package:news_app/modules/sports/sports.dart';
import 'package:news_app/network/local/cache_helper.dart';
import 'package:news_app/network/remote/dio_helper.dart';

 class NewsCubit extends Cubit<NewsStates>{
    NewsCubit() : super(NewsInitialState());

    static NewsCubit get(context) => BlocProvider.of(context);

    List<BottomNavigationBarItem> items = [
        BottomNavigationBarItem(icon:Icon(Icons.business), label: "Business"),
        BottomNavigationBarItem(icon:Icon(Icons.sports), label: "Sports"),
        BottomNavigationBarItem(icon:Icon(Icons.science), label: "Sciences"),
    ];

    int currentIndex= 0;

    List<Widget> screen = [
        BusinessScreen(),
        SportsScreen(),
        SciencesScreen(),
    ];

    List<String> titles =[
        'Business',
        'Sports',
        'Sciences',
    ];

    void ChangeIndex(index){
        currentIndex = index;

        if (index == 1){

          emit(NewsBottomNavState());
          getSports();
        }
        else if (index ==2){
          emit(NewsBottomNavState());
          getScience();
        }else{
          emit(NewsGetBusinessSuccessState());
        }
        
    }

    List<dynamic> business = [];
    List<dynamic> sports = [];
    List<dynamic> science = [];
    // List<dynamic> allNews = [];

    bool isLight = true;

    void changeMode({
      bool? fromShared,
    }){
      if (fromShared != null){
        isLight = fromShared;
      emit(ChangeModeState());
      }
      else{
        isLight = !isLight;
        CacheHelper.setBool(key: 'isLight', value: true);
      emit(ChangeModeState());
      }
    }


    void getBusiness() {

     

      if (business.isEmpty){

         emit(NewsGetBusinessLoadingState());

         DioHelper.getData(
         url: 'v2/top-headlines',
         query: {   
         'category' : 'business',
         'apiKey' : 'fff90596c1804445b8b003bd1d7d945d'
         } 
        ).then((value) { //value = Response Object not String || Response contione (Data) & (DtatusCode) & (headers)
         
        business = value.data['articles'];
        print(business.toString());
          // business = allNews.where((item) => item['section'] == 'Business').toList();
          // sports = allNews.where((item) => item['section'] == 'Sports').toList();
          // sciences = allNews.where((item) => item['section'] == 'Science').toList();

           emit(NewsGetBusinessSuccessState());

          // print(value.data.toString()); //يطلع ال json اللي رجع من السيرفر 
          }).catchError((error){
              print(error.toString());
              emit(NewsGetBusinessErrorState(error));
            });
      } else {
        emit(NewsGetBusinessSuccessState());
      }
          }

      
      void getSports() {

        
        
      if (sports.isEmpty){
              emit(NewsGetSportsLoadingState());
        DioHelper.getData(
         url: 'v2/top-headlines',
         query: { //return object (Response DataType)
         'category' : 'sports',
         'apiKey' : 'fff90596c1804445b8b003bd1d7d945d'
         } 
        ).then((value) { 
        sports = value.data['articles'];
        print(sports.toString());

           emit(NewsGetSportsSuccessState());

          }).catchError((error){
              print(error.toString());
              emit(NewsGetSportsErrorState(error));
            });
      }else{
        emit(NewsGetSportsSuccessState());
      }     
    }

      
      void getScience() {

        if (science.isEmpty){
           emit(NewsGetScienceLoadingState());
          DioHelper.getData(
         url: 'v2/top-headlines',
         query: {  
         'category' : 'science',
         'apiKey' : 'fff90596c1804445b8b003bd1d7d945d'
         } 
        ).then((value) { 
         
        science = value.data['articles'];
        print(science.toString());

           emit(NewsGetScienceSuccessState());

         
          }).catchError((error){
              print(error.toString());
              emit(NewsGetScienceErrorState(error));
            });
          
        }else{
          emit(NewsGetScienceSuccessState());
        }   
     }

     List<dynamic> search = [];

      void getSearch(String value) {

        if (science.isEmpty){
           emit(NewsGetSearchLoadingState());
          DioHelper.getData(
         url: 'v2/everything',
         query: {  
         'q' : value,
         'apiKey' : 'fff90596c1804445b8b003bd1d7d945d'
         } 
        ).then((value) { 
         
        search = value.data['articles'];
        print(science.toString());

           emit(NewsGetSearchSuccessState());

         
          }).catchError((error){
              print(error.toString());
              emit(NewsGetSearchErrorState(error));
            });
          
        }else{
          emit(NewsGetSearchSuccessState());
        }   
     }


}