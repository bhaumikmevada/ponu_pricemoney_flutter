
import 'package:go_router/go_router.dart';
import 'package:ponu_pricemoney/features/home/bottom_drawer_screen.dart';
import 'package:ponu_pricemoney/features/home/home_screen.dart';
import 'package:ponu_pricemoney/features/login/login_screen.dart';
import 'package:ponu_pricemoney/features/product/product_screen.dart';
import 'package:ponu_pricemoney/features/splash_screen.dart';

class AppRoutes {

  static String splashScreenRoute = "/SplashScreen";
  static String loginScreenRoute = "/LoginScreen";
  static String homeScreenRoute = "/HomeScreen";
  static String productListScreenRoute = "/ProductListScreen";
  static String bottomDrawerScreen = "/BottomDrawerScreen";

  static final GoRouter goRouter = GoRouter(
    initialLocation: splashScreenRoute,
    routes: [
      GoRoute(
          path: bottomDrawerScreen,
          builder: (context,state) => BottomDrawerScreen()
      ),
      GoRoute(
          path: splashScreenRoute,
          builder: (context,state) => SplashScreen()
      ),
      GoRoute(
        path: loginScreenRoute,
        builder: (context,state) => LoginScreen()
      ),
      GoRoute(
        path: homeScreenRoute,
        builder: (context,state) => HomeScreen()
      ),
      GoRoute(
        path: productListScreenRoute,
        builder: (context,state) => ProductScreen()
      )
    ]
  );
}