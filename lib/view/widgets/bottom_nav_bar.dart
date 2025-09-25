import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

typedef BottomNavTap = void Function(int index);

class CommonBottomNavBar extends StatelessWidget {
  const CommonBottomNavBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final BottomNavTap onTap;

  @override
  Widget build(BuildContext context) {
    final List<IconData> icons = <IconData>[
      CupertinoIcons.house_fill,
      CupertinoIcons.search,
      CupertinoIcons.square_grid_2x2,
      CupertinoIcons.calendar,
      CupertinoIcons.person,
    ];
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: Color(0xFF2A2A2A),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List<Widget>.generate(icons.length, (int i) {
          final bool sel = i == currentIndex;
          return GestureDetector(
            onTap: () => onTap(i),
            child: Icon(icons[i], color: sel ? Colors.white : const Color(0xFF666666), size: 20),
          );
        }),
      ),
    );
  }
}


