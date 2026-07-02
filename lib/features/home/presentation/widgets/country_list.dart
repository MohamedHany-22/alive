import 'package:flutter/material.dart';

import 'country_chip.dart';

class CountryList extends StatefulWidget {
  const CountryList({super.key});

  @override
  State<CountryList> createState() => _CountryListState();
}

class _CountryListState extends State<CountryList> {
  int selectedIndex = 0;

  final countries = const [
    {
      "title": "Global",
      "flag": "🌐",
    },
    {
      "title": "India",
      "flag": "🇮🇳",
    },
    {
      "title": "Philippines",
      "flag": "🇵🇭",
    },
    {
      "title": "Brazil",
      "flag": "🇧🇷",
    },
    {
      "title": "Vietnam",
      "flag": "🇻🇳",
    },
    {
      "title": "Indonesia",
      "flag": "🇮🇩",
    },
    {
      "title": "Thailand",
      "flag": "🇹🇭",
    },
    {
      "title": "Japan",
      "flag": "🇯🇵",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: countries.length,
        itemBuilder: (context, index) {
          final item = countries[index];

          return CountryChip(
            title: item["title"] as String,
            flag: item["flag"],
            isSelected: selectedIndex == index,
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
          );
        },
      ),
    );
  }
}