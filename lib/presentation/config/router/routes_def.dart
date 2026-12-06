part of 'route_config.dart';


// -----------------------------------------------------
final _routes = GoRouter(
    routes: [
      // homeView
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeView(),
      ),

      GoRoute(
        path: '/lottery-settings',
        pageBuilder: (context, state) 
          => _translateAnimationPageBuilder(context, state, const LotterySettingsView() ),
        routes: [
          GoRoute(
            path: 'exception-list',
            pageBuilder: (context, state) 
              => _translateAnimationPageBuilder(context, state, const ExceptionListView() ),
          ),
        ],
      ),

      GoRoute(
        path: '/remove-ads',
        pageBuilder: (context, state) => _translateAnimationPageBuilder(context, state, const RemoveAdsScreen() ),
      ),
      
      GoRoute(
        path: '/unlock-design-themes',
        pageBuilder: (context, state) => _translateAnimationPageBuilder(context, state, const UnlockThemeScreen() ),
      ),

      GoRoute(
        path: '/desing-theme',
        pageBuilder: (context, state) => _translateAnimationPageBuilder(context, state, const DesingTheme()),
      ),

      GoRoute(
        path: '/sort-list',
        pageBuilder: (context, state) => _translateAnimationPageBuilder(context, state, const SortListLottery()),
      ),

      GoRoute(
        path: '/play-lottery',
        pageBuilder: (context, state) => _translateAnimationPageBuilder(context, state, const LotteryView()),
      ),

      GoRoute(
        path: '/audio-management',
        pageBuilder: (context, state) => _translateAnimationPageBuilder(context, state, const AudioManagement()),
      ),

      // GoRoute(
      //   path: '/lottery-content',
      //   pageBuilder: (context, state) => _translateAnimationPageBuilder(context, state, const LotteryContent()),
      // ),
    ]
  );
  // -----------------------------------------------------