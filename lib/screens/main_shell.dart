import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common/bottom_nav_bar.dart';
import 'home/home_screen.dart';
import 'products/product_listing_screen.dart';
import 'cart/cart_screen.dart';
import 'profile/profile_screen.dart';

class MainShell extends StatefulWidget {
  final int initialIndex;

  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  final List<Widget> _screens = const [
    _HomeWrapper(),
    _CategoriesWrapper(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      appBar: null,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: AtelierBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

// Home wrapped in scaffold without appbar (has its own sliver appbar via custom scroll)
class _HomeWrapper extends StatelessWidget {
  const _HomeWrapper();

  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}

// Categories wrapped in scaffold
class _CategoriesWrapper extends StatelessWidget {
  const _CategoriesWrapper();

  @override
  Widget build(BuildContext context) {
    return const ProductListingScreen();
  }
}
