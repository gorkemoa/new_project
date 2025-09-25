import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'calendar_view.dart';
import 'search_view.dart';
import 'widgets/bottom_nav_bar.dart';
import 'profile_view.dart';
import 'home_view.dart';

class CareerView extends StatelessWidget {
  const CareerView({super.key});

  @override
  Widget build(BuildContext context) {
    const Color background = Color(0xFF1A1A1A);
    return Scaffold(
      backgroundColor: background,
      bottomNavigationBar: CommonBottomNavBar(
        currentIndex: 2,
        onTap: (int i) {
          if (i == 2) return; // already here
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
          if (i == 1) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const SearchView(),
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
        child: Column(
          children: <Widget>[
            const SizedBox(height: 8),
            const _TopBar(),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                children: const <Widget>[
                  _SectionHeader(),
                  SizedBox(height: 12),
                  _JobCard(
                    bg: Color(0xFFD9CCFF),
                    title: 'UX Designer',
                    company: 'Google',
                    location: 'California, USA',
                    description:
                        'We are looking for a talented UX Designer experienced in crafting intuitive user interfaces.',
                    chips: <_ChipData>[
                      _ChipData('Full-time', Color(0xFFE6F7FF), Color(0xFF34A8FF)),
                      _ChipData('Middle', Color(0xFFF1D7FF), Color(0xFFB35DFF)),
                    ],
                    logo: '🟢',
                  ),
                  SizedBox(height: 12),
                  _JobCard(
                    bg: Color(0xFFFFE68F),
                    title: 'QA Engineer',
                    company: 'Microsoft',
                    location: 'New York, USA',
                    description:
                        'Our Company looking for a professional QA Engineer. Hybrid work format and pleasant office.',
                    chips: <_ChipData>[
                      _ChipData('Hybrid', Color(0xFFEAF8FF), Color(0xFF28A9E0)),
                      _ChipData('Middle+', Color(0xFFF1D7FF), Color(0xFFB35DFF)),
                    ],
                    logo: '🟦',
                  ),
                  SizedBox(height: 12),
                  _JobCard(
                    bg: Color(0xFFC8D7FF),
                    title: 'Junior UI Designer',
                    company: 'Sky',
                    location: 'London, UK',
                    description:
                        'We\'re here to drive digital communication through technology innovation. The Group Digital Engagement.',
                    chips: <_ChipData>[
                      _ChipData('Remotely', Color(0xFFEAF8FF), Color(0xFF28A9E0)),
                      _ChipData('Junior', Color(0xFFE9FFD7), Color(0xFF2FBF00)),
                    ],
                    logo: '🌀',
                  ),
                  SizedBox(height: 12),
                  _JobCard(
                    bg: Color(0xFFFF9B86),
                    title: 'Content Designer',
                    company: 'Lsn Hayni',
                    location: 'Warsaw, Poland',
                    description: 'We\'re looking for a content designer. Hybrid format.',
                    chips: <_ChipData>[
                      _ChipData('Contract', Color(0xFFFFF0E0), Color(0xFFEA580C)),
                    ],
                    logo: '🟠',
                  ),
                  SizedBox(height: 90),
                ],
              ),
            ),
          ],
        ),
      ),
      
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const <Widget>[
              Icon(CupertinoIcons.heart, color: Colors.white, size: 20),
              Text(
                'Career',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800),
              ),
              Icon(CupertinoIcons.search, color: Colors.white, size: 20),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const <Widget>[
              Text('Jobs', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
              Icon(CupertinoIcons.line_horizontal_3_decrease, color: Colors.white, size: 18),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader();
  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

class _ChipData {
  const _ChipData(this.text, this.bg, this.fg);
  final String text;
  final Color bg;
  final Color fg;
}

class _JobCard extends StatelessWidget {
  const _JobCard({
    required this.bg,
    required this.title,
    required this.company,
    required this.location,
    required this.description,
    required this.chips,
    required this.logo,
  });

  final Color bg;
  final String title;
  final String company;
  final String location;
  final String description;
  final List<_ChipData> chips;
  final String logo;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: Text(logo, style: const TextStyle(fontSize: 16)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: Text(title,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.black)),
                        ),
                        Text(location,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.black87)),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(company, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.black87, height: 1.2),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: chips
                .map((chip) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: chip.bg, borderRadius: BorderRadius.circular(16)),
                      child: Text(chip.text, style: TextStyle(color: chip.fg, fontWeight: FontWeight.w700, fontSize: 12)),
                    ))
                .toList(),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: const <Widget>[
              _CircleIcon(CupertinoIcons.heart),
              SizedBox(width: 8),
              _CircleIcon(CupertinoIcons.chevron_down),
            ],
          )
        ],
      ),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  const _CircleIcon(this.icon);
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: const BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 14),
    );
  }
}


