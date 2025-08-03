

import 'package:estructura_basica/home/home_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  
  initialLocation: '/',

  routes: [
    GoRoute(path: '/', builder: (context, state) {
      return const HomeScreen();
    },)
  ]

);