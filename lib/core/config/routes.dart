import 'package:go_router/go_router.dart';
import 'package:portfolio/features/public/home/home.dart';


final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const Home(),
    ),
  ],
);
