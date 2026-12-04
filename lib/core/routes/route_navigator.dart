import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor_user_app/features/connections_methods/presentation/ui/pages/calling/calling_screen.dart';
import 'package:soor_user_app/features/connections_methods/presentation/ui/pages/chatting/chatting_screen.dart';
import 'package:soor_user_app/features/connections_methods/presentation/ui/pages/notifications/notifications_screen.dart';
import 'package:soor_user_app/features/layout/presentation/manager/layout_cubit.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_success/order_success.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/order_tracking_screen.dart';
import 'package:soor_user_app/features/profile/presentation/ui/profile_screen.dart';
import 'package:soor_user_app/features/terms/presentation/ui/terms_screen.dart';
import '../../features/auth/presentation/ui/pages/change_password_screen/change_password.dart';
import '../../features/auth/presentation/ui/pages/forget_password_screen/forget_password.dart';
import '../../features/auth/presentation/ui/pages/phone_verification_screen/phone_verification_screen.dart';
import '../../features/auth/presentation/ui/pages/register_screen/register_screen.dart';
import '../../features/auth/presentation/ui/pages/sign_in-screen/sign_in.dart';
import '../../features/auth/presentation/ui/pages/successful_screen/success.dart';
import '../../features/conversation/presentation/ui/conversation_screen.dart';
import '../../features/layout/presentation/ui/pages/layout.dart';
import '../../features/order_setup/presentation/manager/order_details_cubit.dart';
import '../../features/order_setup/presentation/ui/pages/details/details_screen.dart';
import '../../features/order_setup/presentation/ui/pages/details_revision/details_revision_screen.dart';
import '../../features/order_setup/presentation/ui/pages/location_confirm/location_confirm_screen.dart';
import '../../features/order_setup/presentation/ui/pages/location_determinator/location_determinator_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import 'routes.dart';

class RouteNavigator {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (context) => const SplashScreen());
      case AppRoutes.signIn:
        return MaterialPageRoute(builder: (context) => SignIn());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (context) => Register());
      case AppRoutes.phoneCheck:
        final direction = settings.arguments as Map;
        return MaterialPageRoute(
          builder: (context) =>
              PhoneVerification(
                phoneNumber: direction["mobile"],
                screenName: direction["screenName"],
              ),
        );
      case AppRoutes.success:
        final successText = settings.arguments as String;
        return MaterialPageRoute(
          builder: (context) => Success(successText: successText),
        );
      case AppRoutes.forgetPassword:
        return MaterialPageRoute(builder: (context) => const ForgetPassword());
      case AppRoutes.changePassword:
        return MaterialPageRoute(builder: (context) => const ChangePassword());
      case AppRoutes.layout:
        return MaterialPageRoute(
          builder: (context) =>
              MultiBlocProvider(
                providers: [
                  BlocProvider(create: (context) => LayoutCubit(),),
                  BlocProvider(
                    create: (context) => OrderDetailsCubit(),
                  ),
                ],
                child: Layout(),
              ),
        );
      case AppRoutes.conversation:
        return MaterialPageRoute(builder: (context) => ConversationScreen());
      case AppRoutes.terms:
        return MaterialPageRoute(builder: (context) => TermsScreen());
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (context) => ProfileScreen());
      case AppRoutes.locationDeterminator:
        return MaterialPageRoute(
          builder: (context) => LocationDeterminatorScreen(),
        );
      case AppRoutes.locationConfirm:
        return MaterialPageRoute(builder: (context) => LocationConfirmScreen());
      case AppRoutes.details:
        return MaterialPageRoute(
          builder: (context) =>
              BlocProvider(
                create: (context) => OrderDetailsCubit(),
                child: DetailsScreen(),
              ),
        );
      case AppRoutes.detailsRevision:
        return MaterialPageRoute(builder: (context) => DetailsRevisionScreen());
      case AppRoutes.orderSuccess:
        return MaterialPageRoute(builder: (context) => OrderSuccess());
      case AppRoutes.orderTracking:
        return MaterialPageRoute(
          builder: (context) =>
              BlocProvider(
                create: (context) => OrderDetailsCubit(),
                child: OrderTrackingScreen(),
              ),
        );
      case AppRoutes.notifications:
        return MaterialPageRoute(builder: (context) => NotificationsScreen());
      case AppRoutes.chatting:
        return MaterialPageRoute(builder: (context) => ChattingScreen());
      case AppRoutes.calling:
        return MaterialPageRoute(builder: (context) => CallingScreen());
      default:
        return MaterialPageRoute(
          builder: (context) =>
              Scaffold(
                body: Center(
                    child: Text('No route defined for ${settings.name}')),
              ),
        );
    }
  }
}
