import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:rowan/config.dart';
import 'package:rowan/theme.dart';
import 'package:rowan/screens/chair_screen.dart';
import 'package:rowan/screens/home_screen.dart';
import 'package:rowan/screens/login_screen.dart';
import 'package:rowan/screens/profile_screen.dart';
import 'package:rowan/screens/shell.dart';

class RowanApp extends ConsumerWidget {
  const RowanApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(title: 'Rowan', debugShowCheckedModeBanner: false, theme: rowanTheme(), routerConfig: ref.watch(routerProvider));
  }
}

class AuthRefresh extends ChangeNotifier {
  AuthRefresh() {
    if (supabaseConfigured) {
      Supabase.instance.client.auth.onAuthStateChange.listen((_) => notifyListeners());
    }
  }
  bool get signedIn => supabaseConfigured && Supabase.instance.client.auth.currentUser != null;
}

final authRefreshProvider = ChangeNotifierProvider((ref) => AuthRefresh());

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.read(authRefreshProvider);
  return GoRouter(
    initialLocation: '/home',
    refreshListenable: auth,
    redirect: (context, state) {
      if (!supabaseConfigured) return null;
      final loggingIn = state.matchedLocation == '/login';
      if (!auth.signedIn && !loggingIn) return '/login';
      if (auth.signedIn && loggingIn) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (c, s, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/home', builder: (c, s) => const HomeScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/chair', builder: (c, s) => const ChairScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen())]),
        ],
      ),
    ],
  );
});
