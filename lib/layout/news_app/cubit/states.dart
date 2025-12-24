abstract class NewsStates{}

class NewsInitialState extends NewsStates{}

class NewsBottomNavState extends NewsStates{}

class NewsGetBusinessLoadingState extends NewsStates{}

class NewsGetSportsLoadingState extends NewsStates{}

class NewsGetScienceLoadingState extends NewsStates{}

class NewsGetSearchLoadingState extends NewsStates{}

class NewsGetBusinessSuccessState extends NewsStates{}

class NewsGetSportsSuccessState extends NewsStates{}

class NewsGetScienceSuccessState extends NewsStates{}

class NewsGetSearchSuccessState extends NewsStates{}

class ChangeModeState extends NewsStates{}

class NewsGetBusinessErrorState extends NewsStates{
   dynamic error; //عشان ارسله للـواجهه لو مثلا ابي اسوي فيه حاجه
  NewsGetBusinessErrorState(this.error);
}
class NewsGetSportsErrorState extends NewsStates{
   dynamic error; 
  NewsGetSportsErrorState(this.error);
}
class NewsGetScienceErrorState extends NewsStates{
   dynamic error; 
  NewsGetScienceErrorState(this.error);
}
class NewsGetSearchErrorState extends NewsStates{
   dynamic error; 
  NewsGetSearchErrorState(this.error);
}