import 'package:flutter/material.dart';

class HomeNavigatorMain extends StatelessWidget {
  const HomeNavigatorMain({super.key, required this.onGenerateRoute, required this.navigatorKey});
  final GlobalKey<NavigatorState> navigatorKey;
  final Function onGenerateRoute;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (value) {
        if (navigatorKey.currentState!.canPop()) {
          navigatorKey.currentState!.pop();
        }
      },
      canPop: !navigatorKey.currentState!.canPop(),
      child: Navigator(
        key: navigatorKey,
        onGenerateRoute: onGenerateRoute as Route<dynamic> Function(RouteSettings),
      ),
    );
  }
}
