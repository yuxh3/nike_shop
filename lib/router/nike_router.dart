import 'package:go_router/go_router.dart';
import 'package:shop_nike/pages/guild_screen.dart';
import 'package:shop_nike/pages/home_screen.dart';
import 'package:shop_nike/pages/on_board_helper.dart';

abstract class NikeRouter {
  static const String guild = '/guild';
  static const String home = '/home';
  static const String petDetail = '/pet/:id'; // :id 是路径参数
}

final GoRouter router = GoRouter(
    initialLocation: NikeRouter.guild,
    routes: [
      GoRoute(
        path: NikeRouter.guild,
        builder: (context, state) => const GuildScreen(),
      ),
      GoRoute(
        path: NikeRouter.home,
        builder: (context, state) => const HomeScreen(),
      ),
      // GoRoute(
      //   path: NikeRouter.petDetail,
      //   builder: (context, state) => PetDetailPage(
      //     id: state.pathParameters['id']!,
      //   ),
      // )
    ],
    redirect: (context, state) async {
      final location = state.uri.toString();
      print("location $location");
      if (location == NikeRouter.guild) {
        final isOpen = await OnBoardHelper.hasSeenOnboarding();
        print("isOpen $isOpen");
        if (!isOpen) {
          return NikeRouter.guild;
        }
        return NikeRouter.home;
      }
      return null;
    }
);