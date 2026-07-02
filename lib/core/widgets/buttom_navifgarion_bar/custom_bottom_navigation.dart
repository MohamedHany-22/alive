import 'package:flutter/material.dart';

import 'bottom_nav_item.dart';
import 'bottom_navigation_background.dart';
import 'go_live_button.dart';

class CustomBottomNavigation extends StatefulWidget {
  const CustomBottomNavigation({
    super.key,
    this.onChanged,
  });

  final ValueChanged<int>? onChanged;

  @override
  State<CustomBottomNavigation> createState() =>
      _CustomBottomNavigationState();
}

class _CustomBottomNavigationState
    extends State<CustomBottomNavigation> {
  int currentIndex = 0;

  void _changePage(int index) {
    setState(() {
      currentIndex = index;
    });

    widget.onChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SizedBox(
        height: 105,
        width: double.infinity,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [

            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNavigationBackground(),
            ),

            Positioned(
              top: -18,
              child: GoLiveButton(
                onTap: () {
                  // Go Live Action
                },
              ),
            ),

            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [

                    Expanded(
                      child: Row(
                        children: [
                          BottomNavItem(
                            icon: Icons.home_filled,
                            title: "Home",
                            selected: currentIndex == 0,
                            onTap: () => _changePage(0),
                          ),
                          BottomNavItem(
                            icon: Icons.celebration_outlined,
                            title: "Party",
                            selected: currentIndex == 1,
                            onTap: () => _changePage(1),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 90),

                    Expanded(
                      child: Row(
                        children: [
                          BottomNavItem(
                            icon: Icons.chat_bubble_outline,
                            title: "Chats",
                            selected: currentIndex == 2,
                            onTap: () => _changePage(2),
                          ),
                          BottomNavItem(
                            icon: Icons.person_outline,
                            title: "Profile",
                            selected: currentIndex == 3,
                            onTap: () => _changePage(3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}