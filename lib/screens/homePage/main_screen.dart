import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'invoice_list_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  int _roleIndex = 0;
  int _prevIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    InvoiceListScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  final List<IconData> _icons = const [
    Icons.grid_view_rounded,
    Icons.receipt_long_outlined,
    Icons.search,
    Icons.person_outline,
  ];

  void _onTabTap(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _prevIndex = _currentIndex;
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.home_outlined,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 8),
            const Text(
              "Roomzy",
              style: TextStyle(
                color: Color(0xFF3B82F6),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildRoleButton("CHỦ", 0),
                _buildRoleButton("VA", 1),
              ],
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildAnimatedNavBar(),
    );
  }

  Widget _buildAnimatedNavBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      height: 68,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F36),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A1F36).withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final totalWidth = constraints.maxWidth;
          final itemWidth = totalWidth / _icons.length;
          final targetLeft = _currentIndex * itemWidth + itemWidth / 2 - 28;

          return Stack(
            children: [
              // Sliding pill — dung TweenAnimationBuilder, khong can late
              TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: _prevIndex * itemWidth + itemWidth / 2 - 28,
                  end: targetLeft,
                ),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                builder: (context, left, _) {
                  return Positioned(
                    left: left,
                    top: 10,
                    child: Container(
                      width: 56,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B82F6).withOpacity(0.18),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  );
                },
              ),

              // Icons row
              Row(
                children: List.generate(_icons.length, (index) {
                  final isSelected = _currentIndex == index;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => _onTabTap(index),
                      behavior: HitTestBehavior.opaque,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            transitionBuilder: (child, anim) =>
                                ScaleTransition(scale: anim, child: child),
                            child: Icon(
                              _icons[index],
                              key: ValueKey(isSelected),
                              size: isSelected ? 24 : 22,
                              color: isSelected
                                  ? const Color(0xFF3B82F6)
                                  : const Color(0xFF6B7280),
                            ),
                          ),
                          const SizedBox(height: 5),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: isSelected ? 6 : 0,
                            height: isSelected ? 6 : 0,
                            decoration: const BoxDecoration(
                              color: Color(0xFF3B82F6),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRoleButton(String label, int index) {
    final selected = _roleIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _roleIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF3B82F6) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF6B7280),
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}