import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc_complete_series/config/routes/routes_name.dart';
import 'package:flutter_bloc_complete_series/services/session_manager/session_control.dart';

class SplashServices {
  void isLogin(BuildContext context) {
    SessionControl()
        .getUserFromPreference()
        .then((value) {
          if (SessionControl().isLogin ?? false) {
            Timer(
              Duration(seconds: 3),
              () => Navigator.pushNamedAndRemoveUntil(
                context,
                RoutesName.homeScreen,
                (route) => false,
              ),
            );
          } else {
            Timer(
              Duration(seconds: 3),
              () => Navigator.pushNamedAndRemoveUntil(
                context,
                RoutesName.loginScreen,
                (route) => false,
              ),
            );
          }
        })
        .onError((error, stackStrace) {
          Timer(
            Duration(seconds: 3),
            () => Navigator.pushNamedAndRemoveUntil(
              context,
              RoutesName.loginScreen,
              (route) => false,
            ),
          );
        });
  }
}
