import 'package:flutter/material.dart';
import 'package:soor_user_app/features/location_determinator/presentation/ui/widgets/location_info_container.dart';
import 'package:soor_user_app/features/location_determinator/presentation/ui/widgets/location_search_app_bar.dart';

class LocationDeterminatorScreen extends StatelessWidget {
  const LocationDeterminatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network(
            "https://i.pinimg.com/736x/ca/55/2b/ca552bb5aace38f05c4329516680e205.jpg",
            height: double.infinity,
          ),
          Column(
            children: [
              LocationSearchAppBar(),
              Spacer(),
              LocationInfoContainer(),
            ],
          ),
        ],
      ),
    );
  }
}
