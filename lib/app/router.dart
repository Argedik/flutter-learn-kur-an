/// Uygulama içi yönlendirme yapılandırması.
import 'package:go_router/go_router.dart';

import '../features/home/home_screen.dart';
import '../features/letters/letter_detail_screen.dart';
import '../features/letters/letters_screen.dart';
import '../features/lessons/lessons_screen.dart';
import '../features/practice/practice_screen.dart';
import '../features/progress/progress_screen.dart';

enum AppRoute {
  home,
  letters,
  letterDetail,
  lessons,
  practice,
  progress,
}

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: AppRoute.home.name,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/letters',
        name: AppRoute.letters.name,
        builder: (context, state) => const LettersScreen(),
      ),
      GoRoute(
        path: '/letters/:id',
        name: AppRoute.letterDetail.name,
        builder: (context, state) {
          final letterId = state.pathParameters['id'] ?? '';
          return LetterDetailScreen(letterId: letterId);
        },
      ),
      GoRoute(
        path: '/lessons',
        name: AppRoute.lessons.name,
        builder: (context, state) => const LessonsScreen(),
      ),
      GoRoute(
        path: '/practice',
        name: AppRoute.practice.name,
        builder: (context, state) {
          final letterId = state.uri.queryParameters['letterId'];
          return PracticeScreen(letterId: letterId);
        },
      ),
      GoRoute(
        path: '/progress',
        name: AppRoute.progress.name,
        builder: (context, state) => const ProgressScreen(),
      ),
    ],
  );
}
