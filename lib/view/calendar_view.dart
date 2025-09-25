import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'career_view.dart';
import 'search_view.dart';
import 'widgets/bottom_nav_bar.dart';
import 'home_view.dart';
import 'profile_view.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  int selectedDayIndex = 1; // Tue default as in mock

  final List<_Day> days = <_Day>[
    _Day('Mon', '20'),
    _Day('Tue', '21'),
    _Day('Wed', '22'),
    _Day('Thu', '23'),
    _Day('Fri', '24'),
    _Day('Sat', '25'),
    _Day('Sun', '26'),
  ];

  @override
  Widget build(BuildContext context) {
    const Color background = Color(0xFF1A1A1A);
    const Color cardBg = Color(0xFF2A2A2A);
    // const Color lime = Color(0xFFD8FF1F);

    return Scaffold(
      backgroundColor: background,
      bottomNavigationBar: CommonBottomNavBar(
        currentIndex: 3,
        onTap: (int i) {
          if (i == 3) return; // already here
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
            _Header(onPrev: () {}, onNext: () {}),
            const SizedBox(height: 12),
            _DaysStrip(
              days: days,
              selectedIndex: selectedDayIndex,
              onSelect: (int i) => setState(() => selectedDayIndex = i),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ListView(
                    padding: const EdgeInsets.only(top: 16, bottom: 24),
                    children: <Widget>[
                      _SectionHeader(),
                      const SizedBox(height: 12),
                      _TaskCard(
                        title: 'Interface Design',
                        time: '09:00-12:30',
                        tasksText: '1 Task',
                        online: true,
                        background: const _SoftCardColors(
                          start: Color(0xFFC7B7FF),
                          end: Color(0xFFB09CFF),
                          accent: Color(0xFF9B87FF),
                        ),
                        motif: _Motif.blob,
                      ),
                      const SizedBox(height: 12),
                      _TaskCard(
                        title: 'Portfolio Design',
                        time: '14:00-15:00',
                        tasksText: '3 Tasks',
                        online: true,
                        background: const _SoftCardColors(
                          start: Color(0xFFFF7A59),
                          end: Color(0xFFFF5A3C),
                          accent: Color(0xFFFF4A2E),
                        ),
                        motif: _Motif.flower,
                      ),
                      const SizedBox(height: 12),
                      _TaskCard(
                        title: 'Figures in Figma',
                        time: '15:30-17:30',
                        tasksText: '2 Tasks',
                        online: true,
                        background: const _SoftCardColors(
                          start: Color(0xFFD8FF1F),
                          end: Color(0xFFBCE616),
                          accent: Color(0xFFA2CC0F),
                        ),
                        motif: _Motif.circleWave,
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onPrev, required this.onNext});
  final VoidCallback onPrev;
  final VoidCallback onNext;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const <Widget>[
          _RoundIcon(CupertinoIcons.chevron_left),
          Text(
            'CALENDAR',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          _RoundIcon(CupertinoIcons.chevron_right),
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
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, color: Colors.white, size: 16),
    );
  }
}

class _Day {
  const _Day(this.label, this.number);
  final String label;
  final String number;
}

class _DaysStrip extends StatelessWidget {
  const _DaysStrip({required this.days, required this.selectedIndex, required this.onSelect});
  final List<_Day> days;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int i) {
          final bool sel = i == selectedIndex;
          return GestureDetector(
            onTap: () => onSelect(i),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(days[i].label, style: const TextStyle(color: Color(0xFFBEBEBE), fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: sel ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    days[i].number,
                    style: TextStyle(
                      color: sel ? Colors.black : Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemCount: days.length,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const <Widget>[
            SizedBox(height: 4),
            Text('Items and tasks', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
          ],
        ),
        Row(
          children: const <Widget>[
            Text('All', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
            SizedBox(width: 12),
            Text('Unread', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
          ],
        )
      ],
    );
  }
}

enum _Motif { blob, flower, circleWave }

class _SoftCardColors {
  const _SoftCardColors({required this.start, required this.end, required this.accent});
  final Color start;
  final Color end;
  final Color accent;
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({
    required this.title,
    required this.time,
    required this.tasksText,
    required this.online,
    required this.background,
    required this.motif,
  });

  final String title;
  final String time;
  final String tasksText;
  final bool online;
  final _SoftCardColors background;
  final _Motif motif;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 156,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: <Color>[background.start, background.end],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w800),
                        ),
                      ),
                      Text(tasksText, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(time, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Row(
                    children: <Widget>[
                      const Icon(CupertinoIcons.desktopcomputer, size: 16, color: Colors.black87),
                      const SizedBox(width: 6),
                      Text(online ? 'Online' : 'Offline', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
              child: const Icon(CupertinoIcons.arrow_2_circlepath, size: 18, color: Colors.black),
            ),
          ),
          Positioned.fill(child: _MotifPainterWidget(motif: motif, color: background.accent)),
        ],
      ),
    );
  }
}

class _MotifPainterWidget extends StatelessWidget {
  const _MotifPainterWidget({required this.motif, required this.color});
  final _Motif motif;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _MotifPainter(motif: motif, color: color.withOpacity(0.35)),
      ),
    );
  }
}

class _MotifPainter extends CustomPainter {
  _MotifPainter({required this.motif, required this.color});
  final _Motif motif;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    switch (motif) {
      case _Motif.blob:
        for (int i = 0; i < 6; i++) {
          final double r = size.shortestSide * (0.18 + i * 0.03);
          final Offset c = Offset(size.width * 0.6, size.height * 0.55);
          canvas.drawCircle(c.translate(i * 6, i * 2), r, paint);
        }
        break;
      case _Motif.flower:
        final Offset center = Offset(size.width * 0.68, size.height * 0.62);
        final double radius = size.shortestSide * 0.22;
        for (int i = 0; i < 8; i++) {
          final double angle = i * 3.1415 / 4;
          final Offset p = center + Offset(radius * 1.1 * math.cos(angle), radius * 1.1 * math.sin(angle));
          canvas.drawCircle(p, radius, paint);
        }
        canvas.drawCircle(center, radius, paint);
        break;
      case _Motif.circleWave:
        final Offset c = Offset(size.width * 0.6, size.height * 0.6);
        for (double r = size.shortestSide * 0.12; r < size.shortestSide * 0.5; r += size.shortestSide * 0.08) {
          canvas.drawCircle(c, r, paint);
        }
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _MotifPainter oldDelegate) => oldDelegate.motif != motif || oldDelegate.color != color;
}

