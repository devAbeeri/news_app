import 'package:flutter/material.dart';
import 'package:news_app/layout/news_app/cubit/cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';
import 'package:news_app/shared/components/component.dart';


class NewsSearchScreen extends StatelessWidget {
  NewsSearchScreen({super.key});

  var searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit,NewsStates>(
      listener: (BuildContext context, state)=> {  },
         builder: (BuildContext context, state){
          NewsCubit cubit = NewsCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              iconTheme: IconThemeData(
                color: Colors.deepOrange
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  TextFormField(
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                    
                     label: Text('Search'),
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (value){
                     cubit.getSearch(value); // يبحث والنتائج يعبيها في لستة السيرش
                    },
                    validator: (value){
                      if(value!.isEmpty){
                        return 'search must not be embty';
                      }
                        return null;
                    },
                    controller: searchController,
                    
                  ),
                  SizedBox(height: 20,),
                  Expanded(child: articleBuilder(cubit.search)) //يعرض باستخدام لستة السيرش
                ],
              ),
            ),
            
          );
         }
    );
  }
}
         