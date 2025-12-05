// settings_notifier.dart
import 'package:flutter/material.dart';
import 'package:handy_man/core/base/base_notifier.dart';
import 'package:handy_man/core/notifier/language_notifier.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/utils/router/routes.dart';
import 'package:handy_man/utils/storage/hive_storage.dart';
import 'package:handy_man/utils/storage/secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SettingsNotifier extends BaseChangeNotifier {
  bool _notificationSwitch = true;
  bool get notificationSwitch => _notificationSwitch;
  set notificationSwitch(bool v) {
    if (_notificationSwitch != v) {
      _notificationSwitch = v;
      notifyListeners();
    }
  }

  SettingsNotifier() {
    initializeData();
  }

  void initializeData() async {
    await loadUserData();
    final savedValue = HiveStorageService.getNotification();
    if (savedValue != null) {
      _notificationSwitch = savedValue == true;
    }
    notifyListeners();
  }

  Future<void> toggleNotifications() async {
    notificationSwitch = !notificationSwitch;
    await HiveStorageService.setNotification(notificationSwitch);
  }

  void handleNavigation(BuildContext context, String routeKey) {
    switch (routeKey) {
      case 'edit-profile':
        Navigator.pushNamed(context, AppRoutes.editProfile).then((_) => initializeData());
        break;
      case 'edit-jobs':
        Navigator.pushNamed(context, AppRoutes.vendorOnboarding, arguments: true).then((_) => initializeData());
        break;
      case 'change-password':
        Navigator.pushNamed(context, AppRoutes.changePassword);
        break;
      case 'delete-account':
        Navigator.pushNamed(context, AppRoutes.deleteAccount);
        break;
      case 'saved-cards':
        Navigator.pushNamed(context, AppRoutes.savedCards);
        break;
      case 'change-language':
        openLanguagePicker(context);
        break;
      case 'notifications':
        toggleNotifications();
        break;
      case 'about-us':
        Navigator.pushNamed(context, AppRoutes.aboutUs);
        break;
      case 'privacy-policy':
        Navigator.pushNamed(context, AppRoutes.privacyPolicy);
        break;
      case 'logout':
        Navigator.pushNamed(context, '/logout');
        break;
    }
  }

  Future<void> openLanguagePicker(BuildContext context) async {
    final lang = context.read<LanguageNotifier>();
    final current = lang.locale.languageCode;

    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: false,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (ctx) {
        return SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              // Container(
              //   width: double.infinity,
              //   padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              //   decoration: BoxDecoration(
              //     color: AppColors.primary,
              //     borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              //   ),
              //   child: Row(
              //     children: [
              //       const Icon(LucideIcons.languages, color: Colors.white, size: 20),
              //       const SizedBox(width: 10),
              //       Text(
              //         'Change Language',
              //         style: AppFonts.text16.semiBold.white.style,
              //       ),
              //       const Spacer(),
              //     ],
              //   ),
              // ),
              const SizedBox(height: 4),

              // Options
              _LangTile(
                code: 'en',
                title: 'English',
                subtitle: 'English',
                flag: '🇬🇧',
                selected: current == 'en',
                onTap: () => Navigator.pop(ctx, 'en'),
              ),
              _LangTile(
                code: 'ar',
                title: 'العربية',
                subtitle: 'Arabic',
                flag: '🇦🇪',
                selected: current == 'ar',
                onTap: () => Navigator.pop(ctx, 'ar'),
              ),
              _LangTile(
                code: 'es',
                title: 'Español',
                subtitle: 'Spanish',
                flag: '🇪🇸',
                selected: current == 'es',
                onTap: () => Navigator.pop(ctx, 'es'),
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );

    if (selected != null && selected != current) {
      await lang.setLocale(selected);
    }
  }

  Future<void> logoutFunctionality(BuildContext context) async {
    await SecureStorageService.clearData();
    await HiveStorageService.clearOnLogout();
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
  }
}

class _LangTile extends StatelessWidget {
  final String code;
  final String title;
  final String subtitle;
  final String flag;
  final bool selected;
  final VoidCallback onTap;

  const _LangTile({
    required this.code,
    required this.title,
    required this.subtitle,
    required this.flag,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withOpacity(0.06) : cs.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.primary : cs.outlineVariant.withOpacity(0.4),
            width: selected ? 1.2 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppFonts.text14.semiBold.style.copyWith(color: cs.onSurface)),
                  Text(subtitle, style: AppFonts.text12.regular.style.copyWith(color: cs.onSurfaceVariant)),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? AppColors.primary : cs.outlineVariant,
                  width: 2,
                ),
              ),
              child: Container(
                height: 12,
                width: 12,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : Colors.transparent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}