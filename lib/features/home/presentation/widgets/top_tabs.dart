import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_style.dart';

class TopTabs extends StatefulWidget {
  const TopTabs({
    super.key,
    this.onChanged,
  });

  final ValueChanged<int>? onChanged;

  @override
  State<TopTabs> createState() => _TopTabsState();
}

class _TopTabsState extends State<TopTabs> {
  int selectedIndex = 0;

  final tabs = const [
    'Stream',
    'Hot',
    'Follow',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SizedBox(
        height: 45,
        child: Row(
          children: List.generate(
            tabs.length,
                (index) {
              final selected = selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });

                  widget.onChanged?.call(index);
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 250),
                        style: AppTextStyle.title.copyWith(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: selected
                              ? AppColors.primary
                              : Colors.grey,
                        ),
                        child: Text(tabs[index]),
                      ),

                      const SizedBox(height: 6),

                      // AnimatedContainer(
                      //   duration: const Duration(milliseconds: 250),
                      //   curve: Curves.easeOut,
                      //   height: 3,
                      //   width: selected ? 40 : 0,
                      //   decoration: BoxDecoration(
                      //     color: AppColors.primary,
                      //     borderRadius: BorderRadius.circular(10),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}