import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'widgets/bottom_nav_bar.dart';
import 'home_view.dart';
import 'search_view.dart';
import 'career_view.dart';
import 'calendar_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    const Color background = Color(0xFF1A1A1A);
    const Color cardBg = Color(0xFF2A2A2A);
    const Color lime = Color(0xFFD8FF1F);

    return Scaffold(
      backgroundColor: background,
      bottomNavigationBar: CommonBottomNavBar(
        currentIndex: 4,
        onTap: (int i) {
          if (i == 4) return;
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
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 8),
              _TopBar(),
              const SizedBox(height: 8),
              _AvatarAndName(),
              const SizedBox(height: 12),
              _Tabs(),
              const SizedBox(height: 14),
              _FileCard(),
              const SizedBox(height: 14),
              _AnalyticsCard(),
              const SizedBox(height: 90),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const <Widget>[
        _CircleBtn(CupertinoIcons.gear_alt),
        Text('My profile', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
        _StatusDot(),
      ],
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot();
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(width: 24, height: 24, decoration: const BoxDecoration(color: Color(0xFF2A2A2A), shape: BoxShape.circle)),
        Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFFD8FF1F), shape: BoxShape.circle)),
      ],
    );
  }
}

class _CircleBtn extends StatelessWidget {
  const _CircleBtn(this.icon);
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(16)),
      child: Icon(icon, color: Colors.white, size: 16),
    );
  }
}

class _AvatarAndName extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFD8FF1F), width: 3),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0xFF3A3A3A), blurRadius: 0, spreadRadius: 0),
            ],
          ),
          child: const Center(
            child: Text('👀', style: TextStyle(fontSize: 44)),
          ),
        ),
        const SizedBox(height: 10),
        const Text('GORKEM OZTURK', style: TextStyle(color: Color(0xFFC8A7FF), fontSize: 22, fontWeight: FontWeight.w800)),
      ],
    );
  }
}

class _Tabs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(18)),
      padding: const EdgeInsets.all(6),
      child: Row(
        children: <Widget>[
          _Tab(selected: true, label: 'Statistics'),
          _Tab(selected: false, label: 'Portfolio'),
          _Tab(selected: false, label: 'Reviews'),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.selected, required this.label});
  final bool selected;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFD8FF1F) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.black : Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _FileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(18)),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: const Color(0xFFD8FF1F), borderRadius: BorderRadius.circular(12)),
            child: const Icon(CupertinoIcons.doc_text, color: Colors.black),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('DOSYA.pdf', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                  SizedBox(height: 2),
                  Text('Views 39', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
          const _RoundIcon(CupertinoIcons.arrow_down_to_line),
          const SizedBox(width: 8),
          const _RoundIcon(CupertinoIcons.share),
        ],
      ),
    );
  }
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon(this.icon);
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(color: Colors.white12, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }
}

class _AnalyticsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(18)),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Text('Analytics', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFD8FF1F), borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: const <Widget>[
                    Text('10 Days', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800)),
                    SizedBox(width: 4),
                    Icon(CupertinoIcons.chevron_down, size: 12, color: Colors.black),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 180,
            child: Stack(
              children: <Widget>[
                _Bars(),
                
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bars extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const Color lime = Color(0xFFD8FF1F);
    final List<double> values = <double>[40, 80, 38, 72, 64, 90, 30];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: values
          .map((double v) => Container(
                width: 16,
                height: v + 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white12,
                ),
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: 16,
                  height: v,
                  decoration: BoxDecoration(color: lime, borderRadius: BorderRadius.circular(8)),
                ),
              ))
          .toList(),
    );
  }
}


