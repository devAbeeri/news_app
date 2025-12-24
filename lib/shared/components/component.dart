import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/cubit/cubit.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:news_app/modules/web_view/web_view.dart';

Widget buildArticleItem(Map article, context) => BlocBuilder<NewsCubit, NewsStates>(
  builder: (context, state) {
    return InkWell(
      onTap: (){
        NavigateTo(context,WebViewScreen(article['url']) );
      },
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(children: [
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(article['urlToImage'] ?? 'https://i.pinimg.com/originals/cc/c0/a4/ccc0a45d8036727f4ca7e36ce5a7eea7.jpg'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 120,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      article['title'] ?? 'No Title',
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    article['publishedAt'] ?? 'No Date',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  },
);


Widget myDivider(context) => Container(height: 1, color: NewsCubit.get(context).isLight? Colors.deepOrange[100] : Colors.deepOrange[200] );

Widget articleBuilder(List<dynamic> list)=>  ListView.separated(
        physics: BouncingScrollPhysics(), //يشيل الاشارة الزرقاء اللي تظهر بأول اللسته وتخليه ينط معاي
        itemBuilder: (BuildContext context, int index) => buildArticleItem(list[index], context),
        separatorBuilder: (BuildContext context, int index) => myDivider(context),
        itemCount: list.length,
        );

void NavigateTo(context, widget) => Navigator.push(context,
              MaterialPageRoute(builder: (context) => widget,
              )
              );