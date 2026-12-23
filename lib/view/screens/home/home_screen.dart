
import 'package:flutter/material.dart';

import 'package:nga/view/theme/appcolors.dart';
import 'package:nga/view/widgets/home/home_header.dart';

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: AppColors.cardBackground,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Home Header Component
              HomeHeader(
                userName: 'Cameron Williamson',
                onProfileTap: () {
                  debugPrint('Profile tapped');
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}
