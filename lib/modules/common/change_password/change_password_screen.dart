import 'package:handy_man/modules/common/change_password/change_password_notifier.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/utils/enums.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/helpers/password_strength.dart';
import 'package:handy_man/utils/helpers/validations.dart';
import 'package:handy_man/utils/widgets/custom_app_bar.dart';
import 'package:handy_man/utils/widgets/custom_buttons.dart';
import 'package:handy_man/utils/widgets/custom_drawer.dart';
import 'package:handy_man/utils/widgets/custom_textfields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ChangePasswordNotifier(context),
      child: Consumer<ChangePasswordNotifier>(
        builder: (context, changePasswordNotifier, child) {
          return buildBody(context, changePasswordNotifier);
        },
      ),
    );
  }

  Widget buildBody(
      BuildContext context,
      ChangePasswordNotifier changePasswordNotifier,
      ) {
    return Scaffold(
      appBar: CustomAppBar(),
      drawer: CustomDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(25.w),
          child: Form(
            key: changePasswordNotifier.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                headerWidget(context, changePasswordNotifier),
                15.verticalSpace,
                emailAddressTextField(context, changePasswordNotifier),
                15.verticalSpace,
                currentPasswordTextField(context, changePasswordNotifier),
                15.verticalSpace,
                newPasswordTextField(context, changePasswordNotifier),
                10.verticalSpace,
                Align(
                  alignment: Alignment.centerRight,
                  child: PasswordStrengthStars(password: changePasswordNotifier.newPasswordController.text),
                ),
                10.verticalSpace,
                confirmPasswordTextField(context, changePasswordNotifier),
                30.verticalSpace,
                saveButton(context, changePasswordNotifier),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget headerWidget(
      BuildContext context,
      ChangePasswordNotifier changePasswordNotifier,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.locale.changePassword,
          style: AppFonts.text24.regular.style,
        ),
        10.verticalSpace,
        Text(
          context.locale.changePasswordDescription,
          style: AppFonts.text14.regular.style,),
      ],
    );
  }

  Widget emailAddressTextField(
      BuildContext context,
      ChangePasswordNotifier changePasswordNotifier,
      ) {
    return CustomTextField(
      controller: changePasswordNotifier.userIdController,
      fieldName: context.locale.common_user_id,
      isSmallFieldFont: true,
      isEnable: false,
      validator: (value) => Validations.validateUserID(context, value),
    );
  }

  Widget currentPasswordTextField(
      BuildContext context,
      ChangePasswordNotifier changePasswordNotifier,
      ) {
    return CustomTextField(
      controller: changePasswordNotifier.currentPasswordController,
      fieldName: context.locale.currentPassword,
      isSmallFieldFont: true,
      isPassword: true,
      validator: (value) => Validations.validatePassword(context, value),
    );
  }

  Widget newPasswordTextField(
      BuildContext context,
      ChangePasswordNotifier changePasswordNotifier,
      ) {
    return CustomTextField(
      controller: changePasswordNotifier.newPasswordController,
      fieldName: context.locale.newPassword,
      isSmallFieldFont: true,
      isPassword: true,
      validator: (value) => Validations.validatePassword(context, value),
    );
  }

  Widget confirmPasswordTextField(
      BuildContext context,
      ChangePasswordNotifier changePasswordNotifier,
      ) {
    return CustomTextField(
      controller: changePasswordNotifier.confirmPasswordController,
      fieldName: context.locale.confirmPassword,
      isSmallFieldFont: true,
      isPassword: true,
      validator: (value) =>
          Validations.validateConfirmPassword(
              context,
              changePasswordNotifier.newPasswordController.text,
              changePasswordNotifier.confirmPasswordController.text),
    );
  }

  Widget saveButton(
      BuildContext context,
      ChangePasswordNotifier changePasswordNotifier,
      ) {
    return CustomButton(
      onPressed: () => changePasswordNotifier.saveButtonFunctionality(context),
      height: 45,
      isLoading: changePasswordNotifier.loadingState == LoadingState.busy,
      text: context.locale.common_save,
    );
  }
}
