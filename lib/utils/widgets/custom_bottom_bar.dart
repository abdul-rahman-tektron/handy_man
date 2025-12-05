import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/utils/enums.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/helpers/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';


class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final UserRole userRole;
  final Function(int) onTap;

  CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.userRole,
    required this.onTap,
  });

  // Icons stay the same
  final List<IconData> _customerIcons = [
    LucideIcons.layoutDashboard,
    LucideIcons.search,
    LucideIcons.brushCleaning,
  ];
  final List<IconData> _vendorIcons = [
    LucideIcons.layoutDashboard,
    LucideIcons.badgePercent,
    LucideIcons.brushCleaning,
  ];

  bool get isCustomer => userRole == UserRole.tenant || userRole == UserRole.owner;

  @override
  Widget build(BuildContext context) {
    // Localized labels
    final l = context.locale;
    final customerLabels = <String>[
      l.common_dashboard,
      l.nav_explore,
      l.nav_jobs,
    ];
    final vendorLabels = <String>[
      l.common_dashboard,
      l.nav_quotation,
      l.nav_jobs,
    ];

    final icons = isCustomer ? _customerIcons : _vendorIcons;
    final labels = isCustomer ? customerLabels : vendorLabels;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      height: 70,
      child: Row(
        children: List.generate(icons.length, (index) {
          final bool isSelected = index == currentIndex;
          return Expanded(
            child: Center(
              child: InkWell(
                onTap: () => onTap(index),
                borderRadius: BorderRadius.circular(50),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withOpacity(0.9),
                        AppColors.primary.withOpacity(0.85),
                        AppColors.primary.withOpacity(0.65),
                        AppColors.primary.withOpacity(0.85),
                        AppColors.primary.withOpacity(0.9),
                        AppColors.primary,
                      ],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      stops: const [0.0, 0.1, 0.3, 0.5, 0.7, 0.9, 1.0],
                    )
                        : null,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              icons[index],
                              size: ScreenSize.width < 380 ? 18 : 22,
                              color: isSelected ? AppColors.white : AppColors.textPrimary,
                            ),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              transitionBuilder: (child, animation) =>
                                  FadeTransition(opacity: animation, child: child),
                              child: Padding(
                                key: ValueKey('${isSelected}_$index'),
                                padding: const EdgeInsets.only(left: 6),
                                child: Text(
                                  labels[index],
                                  style: (isSelected
                                      ? AppFonts.text12.semiBold.white.style
                                      : AppFonts.text12.semiBold.style)
                                      .copyWith(fontSize: ScreenSize.width < 380 ? 10 : 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}