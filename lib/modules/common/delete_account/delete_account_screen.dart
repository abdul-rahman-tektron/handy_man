import 'package:handy_man/modules/common/delete_account/delete_account_notifier.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/utils/enums.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/helpers/toast_helper.dart';
import 'package:handy_man/utils/helpers/validations.dart';
import 'package:handy_man/utils/widgets/custom_app_bar.dart';
import 'package:handy_man/utils/widgets/custom_buttons.dart';
import 'package:handy_man/utils/widgets/custom_drawer.dart';
import 'package:handy_man/utils/widgets/custom_textfields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => DeleteAccountNotifier(),
      child: Consumer<DeleteAccountNotifier>(
        builder: (context, deleteAccountNotifier, child) {
          return buildBody(context, deleteAccountNotifier);
        },
      ),
    );
  }

  Widget buildBody(
    BuildContext context,
    DeleteAccountNotifier deleteAccountNotifier,
  ) {
    
    return Scaffold(
      appBar: CustomAppBar(),
      drawer: CustomDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(25.w),
          child: Form(
            key: deleteAccountNotifier.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...contentWidget(context, deleteAccountNotifier),
                20.verticalSpace,
                emailAddressTextField(context, deleteAccountNotifier),
                25.verticalSpace,
                deleteAndCancelButtons(context, deleteAccountNotifier),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> contentWidget(BuildContext context, DeleteAccountNotifier deleteAccountNotifier) {
    final userEmail = deleteAccountNotifier.userData?.email ?? "";

    return [
      Text(
        context.locale.deleteAccount,
        style: AppFonts.text24.regular.style,
      ),
      15.verticalSpace,
      Text(
        context.locale.deleteAccountWarning,
        style: AppFonts.text16.regular.style,
      ),
      10.verticalSpace,
      Text(
        context.locale.deleteAccountIrreversible,
        style: AppFonts.text16.regular.style,
      ),
      10.verticalSpace,
      Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: "${context.locale.deleteAccountConfirmText} ",
              style: AppFonts.text16.regular.style,
            ),
            TextSpan(
              text: userEmail,
              style: AppFonts.text16.regular.red.style,
            ),
            TextSpan(
              text: " ${context.locale.common_back}",
              style: AppFonts.text16.regular.style,
            ),
          ],
        ),
      ),
    ];
  }


  Widget emailAddressTextField(
    BuildContext context,
    DeleteAccountNotifier deleteAccountNotifier,
  ) {
    return CustomTextField(
      controller: deleteAccountNotifier.emailAddressController,
      fieldName: context.locale.emailAddress,
      isSmallFieldFont: true,
      validator: (value) => Validations.validateEmail(context, value),
    );
  }

  Widget deleteAndCancelButtons(BuildContext context,
      DeleteAccountNotifier deleteAccountNotifier,
      ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CustomButton(
            text: context.locale.deleteAccount,
            fullWidth: false,
            height: 45,
            backgroundColor: AppColors.error,
            isLoading: deleteAccountNotifier.loadingState == LoadingState.busy,
            onPressed: () {
              final formValid = deleteAccountNotifier.formKey.currentState!.validate();
              final enteredEmail = deleteAccountNotifier.emailAddressController.text;
              final userEmail = deleteAccountNotifier.userData?.email ?? "";

              if (!formValid) return;

              if (enteredEmail != userEmail) {
                ToastHelper.showError(
                  context.locale.incorrectEmailFormat,
                );
                return;
              }

              deleteAccountNotifier.runWithLoadingVoid(() => deleteAccountNotifier.apiDeleteAccount(context));
            },
        ),
        10.horizontalSpace,
        CustomButton(text: context.locale.common_cancel,
          backgroundColor: Colors.white,
          borderColor: AppColors.primary,
          textStyle: AppFonts.text14.regular.style,
          height: 45,
          fullWidth: false,
          onPressed: () {
            deleteAccountNotifier.emailAddressController.clear();
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
