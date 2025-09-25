import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'career_view.dart';
import 'calendar_view.dart';
import 'widgets/bottom_nav_bar.dart';
import 'profile_view.dart';
import 'home_view.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    const Color background = Color(0xFF1A1A1A);
    const Color lime = Color(0xFFD8FF1F);
    const Color chipBorder = Color(0xFF4F4E4E);

    final List<String> popular = <String>['UX/UI', 'Java', 'C++', 'Adobe Photoshop', 'FigmaJam', 'Portfolio'];
    final List<String> categories = <String>[
      'UX/UI Design',
      'Adobe Photoshop',
      'Adobe XD',
      'Java',
      'Lightroom',
      'Adobe Illustrator',
    ];

    return Scaffold(
      backgroundColor: background,
      bottomNavigationBar: CommonBottomNavBar(
        currentIndex: 1,
        onTap: (int i) {
          if (i == 1) return; // already here
          if (i == 0) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const HomeView(),
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ),
            );
            return;
          }
          if (i == 2) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const CareerView(),
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ),
            );
            return;
          }
          if (i == 3) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const CalendarView(),
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ),
            );
            return;
          }
          if (i == 4) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const ProfileView(),
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ),
            );
            return;
          }
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 12),
              _SearchBar(),
              const SizedBox(height: 16),
              const _SectionTitle('Popular search'),
              const SizedBox(height: 8),
              _ChipsRow(values: popular, primary: 'UX/UI'),
              const SizedBox(height: 16),
              const _SectionTitle('Categories',
              style: TextStyle(
                color: Color(0xFFD8FF1F),
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.separated(
                  itemCount: categories.length + 1,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (BuildContext context, int i) {
                    if (i == categories.length) {
                      return Row(
                        children: const <Widget>[
                          Text('See all', style: TextStyle(color: lime, fontSize: 14, fontWeight: FontWeight.w700)),
                          SizedBox(width: 4),
                          Icon(CupertinoIcons.chevron_right, color: lime, size: 14),
                        ],
                      );
                    }
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            categories[i],
                            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                        ),
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            border: Border.all(color: chipBorder, width: 1.5),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(CupertinoIcons.chevron_right, color: Colors.white, size: 14),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
     
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(22),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: const <Widget>[
          Icon(CupertinoIcons.search, color: Colors.white70, size: 18),
          SizedBox(width: 6),
          Expanded(
            child: Text(
              'Search',
              style: TextStyle(color: Colors.white70, fontSize: 15),
            ),
          ),
          Icon(CupertinoIcons.line_horizontal_3_decrease, color: Colors.white70, size: 18),
        ],
      ),
    );
  }
}

class _ChipsRow extends StatelessWidget {
  const _ChipsRow({required this.values, this.primary});
  final List<String> values;
  final String? primary;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: values.map((String v) {
        final bool isPrimary = v == primary;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: isPrimary ? const Color(0xFFD8FF1F) : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            border: isPrimary ? null : Border.all(color: const Color(0xFF4F4E4E), width: 1.5),
          ),
          child: Text(
            v,
            style: TextStyle(
              color: isPrimary ? Colors.black : const Color(0xFFBEBCBC),
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.style});
  final String title;
  final TextStyle? style;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: style ?? const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
    );
  }
}

 
