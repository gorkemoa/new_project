import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'search_view.dart';
import 'career_view.dart';
import 'calendar_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List<String> skillTags = [
    'UX/UI',
    'Python', 
    'Marketing',
    'Game dev',
    'Coding',
    'Java',
  ];
  
  int selectedSkillIndex = 0;
  int selectedBottomNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A), // Dark background
      body: SafeArea(
        child: Column(
          children: [
            // Status Bar simulation
            
            // Main content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal:10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
            const SizedBox(height: 12),
                    
                    // Profile Header
                    _buildProfileHeader(),
                    
                    const SizedBox(height: 20),
                    
                    // Skills Pills
                    _buildSkillsPills(),
                    
                    const SizedBox(height: 20),
                    
                    // Courses Section
                    _buildSectionTitle('Courses'),
                    const SizedBox(height: 12),
                    _buildCoursesSection(),
                    
                    const SizedBox(height: 20),
                    
                    // Lectures Section
                    _buildSectionTitle('Lectures'),
                    const SizedBox(height: 12),
                    _buildLecturesSection(),
                    
                    const SizedBox(height: 20),
                    
                    // On Top Section
                    _buildSectionTitle('On Top'),
                    const SizedBox(height: 12),
                    _buildOnTopSection(),
                    
                    const SizedBox(height: 100), // Bottom padding for navigation
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildProfileHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Avatar with eyes
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF333333), width: 2),
              ),
              child: const Center(
                child: Text(
                  '👀',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Hello, Görkem',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontFamily: 'SeafontFreeDemo',
              ),
            ),
          ],
        ),
        // Toggle switch
        IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_outlined),color: Colors.white,)
      ],
    );
  }

  Widget _buildSkillsPills() {
    return SizedBox(
      height: 34,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: skillTags.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedSkillIndex;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedSkillIndex = index;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF333333) : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: const Color.fromARGB(255, 79, 78, 78),
                  width: 3,
                ),
              ),
              child: Text(
                skillTags[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color.fromARGB(255, 190, 188, 188),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'SeafontFreeDemo',
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        fontFamily: 'SeafontFreeDemo',
      ),
    );
  }

  Widget _buildCoursesSection() {
    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildCourseCard(
            title: 'UX/UI\ndesigner',
            price: '800\$',
            rating: 4.7,
            hours: '147 Hours',
            people: '10k People',
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFD4FF6C), Color(0xFF9AE65C)],
            ),
            character: '🎨',
          ),
          _buildCourseCard(
            title: 'SMM &\nMarketing',
            price: '400\$',
            rating: 4.2,
            hours: '121 Hours',
            people: '',
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFF9A6C), Color(0xFFFF6B35)],
            ),
            character: '📈',
          ),
        ],
      ),
    );
  }

  Widget _buildLecturesSection() {
    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildLectureCard(
            title: 'Figma\ncomponents',
            price: '100\$',
            rating: 4.9,
            hours: '261 Hours',
            people: '3k People',
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFB794F6), Color(0xFF9F7AEA)],
            ),
            character: '🎭',
          ),
          _buildLectureCard(
            title: 'Design portfolio\n+ 2 case',
            price: '300\$',
            rating: 5.0,
            hours: '10 Hours',
            people: '',
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFD93D), Color(0xFFFFC107)],
            ),
            character: '💼',
          ),
        ],
      ),
    );
  }

  Widget _buildOnTopSection() {
    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildOnTopCard(
            title: 'Adobe\nFull course',
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFD32F2F), Color(0xFFB71C1C)],
            ),
            character: '🎯',
          ),
          _buildOnTopCard(
            title: 'JAVA\nDeveloper',
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF66BB6A), Color(0xFF4CAF50)],
            ),
            character: '☕',
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard({
    required String title,
    required String price,
    required double rating,
    required String hours,
    required String people,
    required LinearGradient gradient,
    required String character,
  }) {
    return Container(
      width: 223.71,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            // Left: texts
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'SeafontFreeDemo',
                      height: 1.2,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: Colors.black, size: 11),
                            const SizedBox(width: 2),
                            Text(
                              rating.toString(),
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'SeafontFreeDemo',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          hours,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SeafontFreeDemo',
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    price,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      fontFamily: 'SeafontFreeDemo',
                    ),
                  ),
                  if (people.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        people,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SeafontFreeDemo',
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Right: avatar/illustration
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Colors.white24,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  character,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLectureCard({
    required String title,
    required String price,
    required double rating,
    required String hours,
    required String people,
    required LinearGradient gradient,
    required String character,
  }) {
    return Container(
      width: 223.71,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'SeafontFreeDemo',
                      height: 1.2,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: Colors.white, size: 11),
                            const SizedBox(width: 2),
                            Text(
                              rating.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'SeafontFreeDemo',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          hours,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SeafontFreeDemo',
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    price,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      fontFamily: 'SeafontFreeDemo',
                    ),
                  ),
                  if (people.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        people,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SeafontFreeDemo',
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Colors.white24,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  character,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnTopCard({
    required String title,
    required LinearGradient gradient,
    required String character,
  }) {
    return Container(
      width: 223.71,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          // Character illustration
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                color: Colors.white24,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  character,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'SeafontFreeDemo',
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: Color(0xFF2A2A2A),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildBottomNavItem(Icons.home_filled, 0),
          _buildBottomNavItem(Icons.search, 1),
          _buildBottomNavItem(Icons.explore_outlined, 2),
          _buildBottomNavItem(Icons.calendar_today_outlined, 3),
          _buildBottomNavItem(Icons.person_outline, 4),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icon, int index) {
    final isSelected = selectedBottomNavIndex == index;
    return GestureDetector(
      onTap: () {
        if (index == 1) {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchView()));
          return;
        }
        if (index == 2) {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CareerView()));
          return;
        }
        if (index == 3) {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CalendarView()));
          return;
        }
        setState(() {
          selectedBottomNavIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : const Color(0xFF666666),
          size: 22,
        ),
      ),
    );
  }
}
