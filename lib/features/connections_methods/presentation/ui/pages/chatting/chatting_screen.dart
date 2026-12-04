import 'package:chatview/chatview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:soor_user_app/core/const/assets.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/order_tracking_app_bar.dart';
import '../../../../../../core/extensions/strings.dart';
import '../../../../../../core/routes/routes.dart';
import '../../../../../../core/themes/app_text_styles.dart';

class ChattingScreen extends StatelessWidget {
  const ChattingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OrderTrackingAppBar(
        leading: Icon(Icons.phone),
        onLeadingTap: () {
          Navigator.pushNamed(context, AppRoutes.calling);
        },
        title: SvgPicture.asset(AppAssets.logo),
      ),
      body: ChatView(
        chatBackgroundConfig: ChatBackgroundConfiguration(backgroundColor: Colors.black),
        chatController: ChatController(
          initialMessageList: [],
          scrollController: ScrollController(),
          otherUsers: [
            ChatUser(id: "admin", name: "employee")
          ],
          currentUser: ChatUser(id: "224422", name: "mohammed nasser"),
        ),
        chatViewState: ChatViewState.hasMessages,
      ),
    );
  }
}
