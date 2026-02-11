import 'package:flutter_application_2/theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeInitial());

  bool isDark = false;

  void loadTheme() async {
    final stat = await SharedPreferences.getInstance();
    isDark = stat.getBool('isDark') ?? false;
    emit(ThemeChanged(isDark));
  }

  void toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDark = !isDark;
    await prefs.setBool('isDark', isDark);
    emit(ThemeChanged(isDark));
  }
}
