import 'package:handy_man/core/notifier/language_notifier.dart';
import 'package:handy_man/modules/auth/user_role_selection/user_role_selection_notifier.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/res/images.dart';
import 'package:handy_man/res/styles.dart';
import 'package:handy_man/utils/enums.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/helpers/screen_size.dart';
import 'package:handy_man/utils/widgets/custom_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class UserRoleSelectionScreen extends StatelessWidget {
  const UserRoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserRoleSelectionNotifier(),
      child: Consumer<UserRoleSelectionNotifier>(
        builder: (context, userRoleSelectionNotifier, child) {
          return SafeArea(
            child: Scaffold(
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    imageView(context),
                    20.verticalSpace,
                    mainContent(context, userRoleSelectionNotifier),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget imageView(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      width: ScreenSize.width,
      height: ScreenSize.height * 0.35,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.loginImage),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.6), BlendMode.darken),
        ),
      ),
      child: Stack(children: [_buildLogo(), _buildBottomText(context)]),
    );
  }

  Widget _buildLogo() {
    return Align(
      alignment: Alignment.topLeft,
      child: Image.asset(width: 100.w, AppImages.logo, fit: BoxFit.contain),
    );
  }

  Widget _buildBottomText(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.locale.welcomeToCommunityApp, style: AppFonts.text20.semiBold.white.style),
          10.verticalSpace,
          Text(context.locale.connectingResidents, style: AppFonts.text16.regular.white.style),
          20.verticalSpace,
        ],
      ),
    );
  }

  Widget mainContent(BuildContext context, UserRoleSelectionNotifier userRoleSelectionNotifier) {
    return Padding(
      padding: EdgeInsets.all(15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(context.locale.pleaseChooseYourRole, style: AppFonts.text20.semiBold.style),
          10.verticalSpace,
          Text(context.locale.yourRoleHelpsUs, textAlign: TextAlign.center, style: AppFonts.text16.regular.style),
          20.verticalSpace,
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            children: [
              categoryWidget(context.locale.tenant, AppImages.tenant, () => userRoleSelectionNotifier.selectRoleAndNavigate(context, UserRole.tenant)),
              categoryWidget(context.locale.owner, AppImages.owner, () => userRoleSelectionNotifier.selectRoleAndNavigate(context, UserRole.owner)),
              categoryWidget(context.locale.vendor, AppImages.vendor, () => userRoleSelectionNotifier.selectRoleAndNavigate(context, UserRole.vendor)),
            ],
          ),
          20.verticalSpace,
          languageWidget(context),
        ],
      ),
    );
  }

  Widget languageWidget(BuildContext context) {
    final langNotifier = context.watch<LanguageNotifier>();
    final currentLang = langNotifier.locale.languageCode; // 'en', 'ar', 'es'

    Widget chip({
      required String code,
      required String label,
    }) {
      final isSelected = currentLang == code;
      return ChoiceChip(
        label: Text(
          label,
          style: AppFonts.text14.regular.style.copyWith(
            color: isSelected ? AppColors.white : AppColors.secondary,
          ),
        ),
        selected: isSelected,
        checkmarkColor: AppColors.white,
        selectedColor: AppColors.secondary,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: AppColors.secondary),
        ),
        onSelected: (selected) async {
          if (selected && !isSelected) {
            await langNotifier.setLocale(code); // requires setLocale(String) in LanguageNotifier
          }
        },
      );
    }

    return Column(
      children: [
        Text(
          context.locale.changeLanguageTo,
          style: AppFonts.text16.regular.style,
          textAlign: TextAlign.center,
        ),
        10.verticalSpace,
        Wrap(
          spacing: 10,
          children: [
            chip(code: 'en', label: 'English'),
            chip(code: 'ar', label: 'العربية'),
            chip(code: 'es', label: 'Español'),
          ],
        ),
      ],
    );
  }

  Widget categoryWidget(String title, String images, Function() onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 120,
        width: 120,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.primary),
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 7)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(images, height: 60, width: 60),
            10.verticalSpace,
            Text(title, style: AppFonts.text14.regular.style),
          ],
        ),
      ),
    );
  }
}