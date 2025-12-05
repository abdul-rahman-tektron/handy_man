import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/utils/widgets/custom_app_bar.dart';
import 'package:share_plus/share_plus.dart'; // 👈 add share_plus in pubspec.yaml

class ConsentDetailsScreen extends StatelessWidget {
  final String consentText;
  final int? jobId;
  final String? vendorName;

  const ConsentDetailsScreen({
    super.key,
    required this.consentText,
    this.jobId,
    this.vendorName,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton(onPressed: () {
          final subject = "Home Access Consent"
              "${jobId != null ? " - Job #$jobId" : ""}";
          Share.share(
            consentText,
            subject: subject,
          );
        },
        ),
        appBar: CustomAppBar(),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (jobId != null || (vendorName?.isNotEmpty ?? false)) ...[
                if (jobId != null)
                  Text(
                    "Job ID: $jobId",
                    style: AppFonts.text14.semiBold.style,
                  ),
                if (vendorName?.isNotEmpty ?? false) ...[
                  4.verticalSpace,
                  Text(
                    "Vendor: $vendorName",
                    style: AppFonts.text14.regular.grey.style,
                  ),
                ],
                12.verticalSpace,
                Divider(color: AppColors.textPrimary),
                12.verticalSpace,
              ],
              Text(
                "Customer Access & Consent Details",
                style: AppFonts.text16.semiBold.style,
              ),
              8.verticalSpace,
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    consentText,
                    style: AppFonts.text14.regular.style,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}