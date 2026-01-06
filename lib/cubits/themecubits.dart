import 'package:chatappui/cubits/themestate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubits extends Cubit<ThemeState>{
  ThemeCubits () : super(LightThemeState());
  void toggleTheme(){
    if(state is LightThemeState){
      emit(DarkThemeState());
    }else{
      emit(LightThemeState());
    }

  }
}