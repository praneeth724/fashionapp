import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class AtelierTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showMenu;
  final bool showSearch;
  final bool showBack;
  final List<Widget>? actions;
  final VoidCallback? onMenuTap;
  final VoidCallback? onSearchTap;
  final VoidCallback? onBackTap;

  const AtelierTopBar({
    super.key,
    this.title = 'Digital Atelier',
    this.showMenu = true,
    this.showSearch = true,
    this.showBack = false,
    this.actions,
    this.onMenuTap,
    this.onSearchTap,
    this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface.withOpacity(0.85),
        ),
        child: SafeArea(
          child: Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left side
                if (showBack)
                  GestureDetector(
                    onTap: onBackTap ?? () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: AppColors.onSurfaceVariant, size: 20),
                    ),
                  )
                else if (showMenu)
                  GestureDetector(
                    onTap: onMenuTap,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: const Icon(Icons.menu_rounded,
                          color: AppColors.primary, size: 24),
                    ),
                  )
                else
                  const SizedBox(width: 40),

                // Title
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                    letterSpacing: -0.5,
                  ),
                ),

                // Right side
                if (actions != null)
                  Row(mainAxisSize: MainAxisSize.min, children: actions!)
                else if (showSearch)
                  GestureDetector(
                    onTap: onSearchTap,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: const Icon(Icons.search_rounded,
                          color: AppColors.primary, size: 24),
                    ),
                  )
                else
                  const SizedBox(width: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
