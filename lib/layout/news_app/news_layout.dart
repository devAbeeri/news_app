import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/cubit/cubit.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';
import 'package:news_app/modules/search/news_search.dart';
import 'package:news_app/shared/components/component.dart';


class NewsLayout extends StatelessWidget {
   NewsLayout({super.key});

  @override

  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (BuildContext context, state)=> {  },
         builder: (BuildContext context, state) {
            NewsCubit cubit = NewsCubit.get(context);
           return Scaffold(
            
                   appBar: AppBar(
          title: Text(cubit.titles[cubit.currentIndex]),
          actions: [
            IconButton(onPressed: (){
              NavigateTo(context,NewsSearchScreen());
            }, icon: Icon(Icons.search)),
            IconButton(onPressed: (){
              cubit.changeMode();
            }, icon: Icon(Icons.brightness_4_outlined)),
          ],
            ),
        
            body: cubit.screen[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
            onTap: (index) {
              cubit.ChangeIndex(index);
            },
            currentIndex: cubit.currentIndex,
            items:  cubit.items
            ),
    
            
                 );
         },
    );
  }
}