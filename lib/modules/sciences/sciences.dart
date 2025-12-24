import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/cubit/cubit.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:news_app/shared/components/component.dart';

class SciencesScreen extends StatelessWidget {
  const SciencesScreen({super.key});

  @override
  Widget build(BuildContext context) {

    var cubit = NewsCubit.get(context); 
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (BuildContext context, NewsStates state) {  },
      builder: (BuildContext context, NewsStates state) {
         if (state is NewsGetScienceLoadingState ){
          return Center(child: CircularProgressIndicator(
             color: Colors.deepOrange,
          ));
        } 
        else {
          return articleBuilder(cubit.science);
      }
      },
       );
  }
}