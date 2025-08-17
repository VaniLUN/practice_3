import 'package:flutter/material.dart';
import 'package:mobile_app3/features/login_signup/auth_page/auth_page.dart';
import 'package:mobile_app3/features/login_signup/login_page/login_page.dart';
import 'package:mobile_app3/features/login_signup/privacy_page/privacy_page.dart';
import 'package:mobile_app3/features/login_signup/reset_password_page/reset_password_page.dart';
import 'package:mobile_app3/features/login_signup/success_page/view/success_page_screen.dart';
import 'package:mobile_app3/features/login_signup/verification_page/view/view.dart';
import 'package:mobile_app3/features/menu/maket_page/view/maket_page_screen.dart';
import 'package:mobile_app3/features/menu/map_menu/map_menu.dart';
import 'package:mobile_app3/features/menu/notifications_page/notifications_page.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_change_password/profile_change_password.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_remove/profile_remove.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_settings/profile_settings.dart';
import 'package:mobile_app3/features/splash/view/view.dart';

import '../features/login_signup/signup_page/signup_page.dart';
import '../features/menu/main_page/main_page.dart';

class MyRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (context) => SplashScreen(),
        );
      case '/auth':
        return MaterialPageRoute(
          builder: (context) => AuthPageScreen(),
        );

      case '/signup':
        return MaterialPageRoute(
          builder: (context) => SignupPageScreen(),
        );
      case '/privacy':
        return MaterialPageRoute(
          builder: (context) => PrivacyPageScreen(),
        );
      case '/verification':
        return MaterialPageRoute(
          builder: (context) => VerificationPageScreen(),
        );
      case '/succesfulsignup':
        return MaterialPageRoute(
          builder: (context) => SuccessPageScreen(),
        );
      case '/login':
        return MaterialPageRoute(
          builder: (context) => LoginPageScreen(),
        );
      case '/resetpassword':
        return MaterialPageRoute(
          builder: (context) => ResetPasswordPageScreen(),
        );
      case '/menu':
        return MaterialPageRoute(
          builder: (context) => MainPageScreen(),
        );
      case '/notifications':
        return MaterialPageRoute(
          builder: (context) => NotificationsPageScreen(),
        );
      case '/map':
        return MaterialPageRoute(
          builder: (context) => MapMenuScreen(),
        );
      case '/maket':
        return MaterialPageRoute(
          builder: (context) => MaketPageScreen(
            text: settings.arguments as String,
          ),
        );
      case '/profilesettings':
        return MaterialPageRoute(
          builder: (context) => ProfileSettingsScreen(),
        );
      case '/changepassword':
        return MaterialPageRoute(
          builder: (context) => ProfileChangePasswordScreen(),
        );
      case '/profileremove':
        return MaterialPageRoute(
          builder: (context) => ProfileRemoveScreen(),
        );
      // case '/goodspage':
      //   return MaterialPageRoute(
      //     builder: (context) => GoodsPageScreen(
      //       id: (settings.arguments as Map<String, dynamic>)['id'],
      //     ),
      //   );
      // case '/profileedit':
      //   return MaterialPageRoute(builder: (context) => ProfileEditScreen());
      // case '/cartpage':
      //   return MaterialPageRoute(builder: (context) => CartPageScreen());
      // case '/cartpage/cartpagebuy':
      //   return MaterialPageRoute(
      //       builder: (context) => CartBuyPageScreen(
      //             sum: settings.arguments as int,
      //           ));
      // case '/cartpage/cartpagebuy/cartbuysuccess':
      //   return MaterialPageRoute(builder: (context) => CartBuySuccessScreen());
      default:
    }
    return MaterialPageRoute(
        builder: (context) => Scaffold(
              body: Text('no route defined'),
            ));
  }
}
