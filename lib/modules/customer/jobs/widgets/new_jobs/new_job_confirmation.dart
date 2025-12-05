import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/res/images.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/router/routes.dart';
import 'package:handy_man/utils/widgets/custom_app_bar.dart';
import 'package:handy_man/utils/widgets/custom_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class JobRequestConfirmationScreen extends StatelessWidget {
  final String serviceId;

  const JobRequestConfirmationScreen({super.key, required this.serviceId});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          appBar: CustomAppBar(showBackButton: false,),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildAnimation(),
                  25.verticalSpace,
                  _buildThankYouMessage(context),
                  10.verticalSpace,
                  _buildSuccessMessage(context),
                  15.verticalSpace,
                  _buildServiceIdBox(context, serviceId),
                  15.verticalSpace,
                  _buildInfoText(context),
                  50.verticalSpace,
                  _buildViewVendorsButton(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Animation (Lottie)
  Widget _buildAnimation() {
    return Lottie.asset(AppImages.planningGif, height: 250);
  }

  /// "Thank You!" Heading
  Widget _buildThankYouMessage(BuildContext context) {
    return Text(context.locale.requestSentSuccessfully, style: AppFonts.text24.semiBold.style);
  }

  /// Service request confirmation message
  Widget _buildSuccessMessage(BuildContext context) {
    return Text(
      context.locale.jobRequestSubmittedToVendors,
      style: AppFonts.text16.regular.style,
      textAlign: TextAlign.center,
    );
  }

  /// Service ID Display Box
  Widget _buildServiceIdBox(BuildContext context, String id) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(context.locale.requestIdColon, style: AppFonts.text16.regular.style),
          Text(id, style: AppFonts.text16.semiBold.blue.style),
        ],
      ),
    );
  }

  /// Additional Info Text
  Widget _buildInfoText(BuildContext context) {
    return Column(
      children: [
        Text(
          context.locale.collectingBestQuotations,
          style: AppFonts.text16.regular.style,
          textAlign: TextAlign.center,
        ),
        15.verticalSpace,
        Text(
          context.locale.vendorsWillNotify,
          style: AppFonts.text16.regular.style,
          textAlign: TextAlign.center,
        ),
        25.verticalSpace,
        Text(context.locale.monitorProgressFromSection("Dashboard"),
            style: AppFonts.text16.regular.style,
          textAlign: TextAlign.center,
        )
      ],
    );
  }

  /// Call-to-action Button
  Widget _buildViewVendorsButton(BuildContext context) {
    return CustomButton(
      onPressed: () {

        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.customerBottomBar, (route) => false, arguments: {'currentIndex': 0},);
      },
      text: context.locale.backToDashboard,
    );
  }
}
