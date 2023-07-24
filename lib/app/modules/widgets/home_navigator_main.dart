import 'package:flutter/material.dart';

class HomeNavigatorMain extends StatelessWidget {
  const HomeNavigatorMain(
      {super.key, required this.onGenerateRoute, required this.navigatorKey});
  final GlobalKey<NavigatorState> navigatorKey;
  final Function onGenerateRoute;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (navigatorKey.currentState!.canPop()) {
          navigatorKey.currentState!.pop();
          return false;
        }
        return true;
      },
      child: Navigator(
        key: navigatorKey,
        onGenerateRoute:
            onGenerateRoute as Route<dynamic> Function(RouteSettings),
      ),
    );
  }
}
