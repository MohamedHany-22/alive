import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/buttom_navifgarion_bar/custom_bottom_navigation.dart';
import '../../data/datasource/dummy_data.dart';
import '../widgets/card/stream_grid.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/country_list.dart';
import '../widgets/top_tabs.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 15.h,
            ),
            const CustomAppBar(),
            SizedBox(
              height: 10.h,
            ),
            TopTabs(
              onChanged: (index) {
                setState(() {
                  selectedTab = index;
                });
              },
            ),
            SizedBox(
              height: 8.h,
            ),
            const CountryList(),
            const SizedBox(height: 15),
            Expanded(
              child: StreamGrid(
                streams: streams,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigation(),
    );
  }
}
