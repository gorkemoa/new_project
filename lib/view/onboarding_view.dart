import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'login_view.dart';
import 'signup_view.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  final List<String> _images = <String>[
    'assets/Onboard.png',
    'assets/Onboard.jpg',
    'assets/Onboard (1).jpg',
    'assets/Onboard (2).jpg',
  ];
  int _currentIndex = 0;
  final List<Color> _buttonColors = <Color>[
    const Color.fromARGB(255, 247, 206, 69),
    const Color.fromARGB(255, 171, 147, 224),
    const Color.fromARGB(255, 220, 193, 255),
    CupertinoColors.black,
  ];

  void _goNext() {
    final bool isLast = _currentIndex == _images.length - 1;
    if (isLast) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const LoginView()),
      );
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color currentColor = _buttonColors[_currentIndex % _buttonColors.length];
    return CupertinoTheme(
      data: CupertinoTheme.of(context).copyWith(primaryColor: currentColor),
      child: DefaultTextStyle.merge(
        style: const TextStyle(fontFamily: 'SeafontFreeDemo'),
        child: Scaffold(
      body: Stack(
        children: <Widget>[
          PageView.builder(
            controller: _pageController,
            onPageChanged: (int i) => setState(() => _currentIndex = i),
            itemCount: _images.length,
            itemBuilder: (BuildContext context, int index) {
              return SizedBox.expand(
                child: Image.asset(
                  _images[index],
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List<Widget>.generate(_images.length, (int i) {
                        final bool active = i == _currentIndex;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: active ? 10 : 8,
                          height: active ? 10 : 8,
                          decoration: BoxDecoration(
                            color: active ? Colors.white : Colors.white70,
                            shape: BoxShape.circle,
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 12),
                    if (_currentIndex < _images.length - 1) ...<Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: CupertinoButton.filled(
                              onPressed: _goNext,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              child: const Text(
                                'Devam',
                                style: TextStyle(fontFamily: 'SeafontFreeDemo', fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else ...<Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: _CupertinoFilledButton(
                              label: 'LOG IN',
                              color: const Color(0xFFFFD6E7), // pastel pink
                              textColor: CupertinoColors.black,
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const LoginView(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: _CupertinoFilledButton(
                              label: 'SIGN UP',
                              color: const Color(0xFFC6F7E2), // pastel mint
                              textColor: CupertinoColors.black,
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const SignupView(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    )));
  }
}

// removed old _CupertinoOutlinedButton (no longer used)

class _CupertinoFilledButton extends StatelessWidget {
  const _CupertinoFilledButton({
    required this.label,
    required this.onPressed,
    required this.color,
    this.textColor = CupertinoColors.white,
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: CupertinoButton(
        onPressed: onPressed,
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontFamily: 'SeafontFreeDemo',
          ),
        ),
      ),
    );
  }
}


