import 'package:estructura_basica/config/routes/app_router.dart';
import 'package:estructura_basica/config/theme/app_theme.dart';
import 'package:estructura_basica/presentation/cubits/theme/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final Brightness platformBrightness = MediaQuery.of(context).platformBrightness;
    final bool isDarkMode = platformBrightness == Brightness.dark;

    return BlocProvider(
      create: (context) => ThemeCubit(
        isDarkMode: isDarkMode,
        lightTheme: AppTheme.light,
        darkTheme: AppTheme.dark,
      ),
      child: BlocBuilder<ThemeCubit, ThemeData>(
        builder: (context, theme) {
          return MaterialApp.router(
            routerConfig: appRouter,
            debugShowCheckedModeBanner: false,
            theme: theme,
          );
        },
      ),
    );
  }
}
