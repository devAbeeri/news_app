import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/cubit/cubit.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:news_app/shared/components/component.dart';

//هنا لما حطيت الكونسيومر بالمكون تبع الويدجت ظلت الصفحه فيها دائرة التحميل هذا لان ما حطيت الكونسيومر بهالصفجه بالتالي الصفحه هذي ما تحدثت الا لما رحت ورجعت لها ثاني مره ، وهذي فايدة البلوك انها يحدث لي الصفحه بنفس الوقت ما يحتاج انا اروح وارجع
//الصفحه لما يكون فيها تحديث ضروري استخد البلوك 

class BusinessScreen extends StatelessWidget {
   const BusinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = NewsCubit.get(context); 
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (BuildContext context, NewsStates state) {  },
      builder: (BuildContext context, NewsStates state) {
         if (state is NewsGetBusinessLoadingState ){
          return Center(child: CircularProgressIndicator(
            color: Colors.deepOrange,
         
          ));
        } 
        else {
          return articleBuilder(cubit.business);
      }
      },
       );
  }
}