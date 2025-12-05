import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/widgets/custom_textfields.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import 'package:handy_man/modules/customer/dashboard/quotation_list/quotation_list_notifier.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/utils/widgets/custom_app_bar.dart';
import 'package:handy_man/utils/widgets/custom_buttons.dart';

class BookingConsentScreen extends StatelessWidget {
  final int? jobId;
  final int? quotationRequestId;
  final int? quotationResponseId;
  final int? vendorId;
  final String? vendorName;
  final DateTime? requestedDate;
  final String? initialNote; // optional default note if you want

  const BookingConsentScreen({
    super.key,
    required this.jobId,
    required this.quotationRequestId,
    required this.quotationResponseId,
    required this.vendorId,
    required this.requestedDate,
    this.vendorName = "",
    this.initialNote,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<QuotationListNotifier>(
      builder: (context, notifier, _) {
        return SafeArea(
          child: Scaffold(
            appBar: CustomAppBar(),
            body: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context, notifier),
                  25.verticalSpace,
                  _buildPresenceQuestion(context, notifier),
                  if (notifier.consentIsAtHome == false) ...[
                    16.verticalSpace,
                    _buildOkWhenOutQuestion(context, notifier),
                    if (notifier.consentOkWhenOut == true) ...[
                      12.verticalSpace,
                      _buildKeyLocationField(context, notifier),
                    ] else if (notifier.consentOkWhenOut == false) ...[
                      12.verticalSpace,
                      _buildAltTimeField(context, notifier),
                    ],
                  ],
                  16.verticalSpace,
                  _buildExtraNotesField(context, notifier),
                  20.verticalSpace,
                  _buildRulesAndTerms(context),
                  16.verticalSpace,
                  _buildAcceptTermsCheckbox(context, notifier),
                  20.verticalSpace,
                  _buildBottomButtons(context, notifier),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, QuotationListNotifier notifier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Before we confirm your booking, please review and acknowledge the US home access consent.",
          style: AppFonts.text14.regular.style,
        ),
        20.verticalSpace,
        if (vendorName?.isNotEmpty ?? false)
          Text(
            "Service by: $vendorName",
            style: AppFonts.text14.semiBold.primary.style,
          ),
        10.verticalSpace,
        Text(
          "Requested service date: ${requestedDate?.formatDate() ?? ""}",
          style: AppFonts.text14.semiBold.style,
        ),
        // 6.verticalSpace,
        // TextField(
        //   controller: notifier.consentVisitDateController,
        //   readOnly: true,
        //   decoration: InputDecoration(
        //     hintText: "Select service date (yyyy-MM-dd)",
        //     hintStyle: AppFonts.text12.regular.grey.style,
        //     border: OutlineInputBorder(
        //       borderRadius: BorderRadius.circular(8.r),
        //     ),
        //     suffixIcon: const Icon(Icons.calendar_today, size: 20),
        //   ),
        //   onTap: () async {
        //     final now = DateTime.now();
        //     final picked = await showDatePicker(
        //       context: context,
        //       initialDate: now,
        //       firstDate: now,
        //       lastDate: now.add(const Duration(days: 60)),
        //     );
        //     if (picked != null) {
        //       notifier.setVisitDate(picked);
        //     }
        //   },
        // ),
      ],
    );
  }

  Widget _buildPresenceQuestion(BuildContext context, QuotationListNotifier notifier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "1. Will you be at home at the requested service date?",
          style: AppFonts.text14.semiBold.style,
        ),
        8.verticalSpace,
        Row(
          children: [
            Expanded(
              child: RadioListTile<bool>(
                value: true,
                groupValue: notifier.consentIsAtHome,
                dense: true,
                fillColor: MaterialStateProperty.all(AppColors.primary),
                contentPadding: EdgeInsets.zero,
                title: Text("Yes, I will be home", style: AppFonts.text14.regular.style),
                onChanged: (val) => notifier.setIsAtHome(val),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: RadioListTile<bool>(
                value: false,
                groupValue: notifier.consentIsAtHome,
                dense: true,
                fillColor: MaterialStateProperty.all(AppColors.primary),
                contentPadding: EdgeInsets.zero,
                title: Text("No, I will not be home", style: AppFonts.text14.regular.style),
                onChanged: (val) => notifier.setIsAtHome(val),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOkWhenOutQuestion(BuildContext context, QuotationListNotifier notifier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "2. Is it okay for the vendor to visit when you are not at home?",
          style: AppFonts.text14.semiBold.style,
        ),
        8.verticalSpace,
        Row(
          children: [
            Expanded(
              child: RadioListTile<bool>(
                value: true,
                groupValue: notifier.consentOkWhenOut,
                dense: true,
                fillColor: MaterialStateProperty.all(AppColors.primary),
                contentPadding: EdgeInsets.zero,
                title: Text("Yes, I allow access when I’m out", style: AppFonts.text14.regular.style),
                onChanged: (val) => notifier.setOkWhenOut(val),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: RadioListTile<bool>(
                value: false,
                groupValue: notifier.consentOkWhenOut,
                dense: true,
                fillColor: MaterialStateProperty.all(AppColors.primary),
                contentPadding: EdgeInsets.zero,
                title: Text("No, please schedule another time", style: AppFonts.text14.regular.style),
                onChanged: (val) => notifier.setOkWhenOut(val),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildKeyLocationField(BuildContext context, QuotationListNotifier notifier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "3. Where will the keys / access details be?",
          style: AppFonts.text14.semiBold.style,
        ),
        6.verticalSpace,
        CustomTextField(
          controller: notifier.consentKeyLocationController,
          isMaxLines: true,
          fieldName: "Detail",
          hintText: "E.g., Keys under the mat, smart lock code, concierge, etc.",
        ),
      ],
    );
  }

  Widget _buildAltTimeField(BuildContext context, QuotationListNotifier notifier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "3. Preferred alternative date",
          style: AppFonts.text14.semiBold.style,
        ),
        6.verticalSpace,
        CustomTextField(
          controller: notifier.consentAltTimeController,
          fieldName: "Select Date",
          keyboardType: TextInputType.datetime,
        ),
      ],
    );
  }

  Widget _buildExtraNotesField(BuildContext context, QuotationListNotifier notifier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          controller: notifier.consentExtraNotesController,
          fieldName: "Additional Notes (optional)",
          hintText: "Pets at home, gate code, parking notes, special instructions, etc.",
          isMaxLines: true,
        ),
      ],
    );
  }

  Widget _buildRulesAndTerms(BuildContext context) {
    final bullets = [
      "This consent applies to in-home services in the US.",
      "If you authorize access while you are not at home, you are responsible for providing accurate key or access details.",
      "Handy Man and the vendor will only use the key/access for the agreed service time.",
      "Please secure valuables and personal items before the visit.",
      "If you request a different time, the vendor may contact you to confirm a new schedule.",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Home Access Rules & Regulations",
          style: AppFonts.text14.semiBold.style,
        ),
        8.verticalSpace,
        ...bullets.map(
              (text) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bullet
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  width: 4,
                  height: 4,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black54, // or AppColors.textPrimary.withOpacity(0.7)
                  ),
                ),
                8.horizontalSpace,
                // Text
                Expanded(
                  child: Text(
                    text,
                    style: AppFonts.text14.regular.grey.style,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAcceptTermsCheckbox(BuildContext context, QuotationListNotifier notifier) {
    return GestureDetector(
      onTap: () {
        notifier.setAcceptedTerms(!notifier.consentAcceptedTerms);
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary, width: 1.5),
              borderRadius: BorderRadius.circular(6),
              color: notifier.consentAcceptedTerms ? AppColors.white : Colors.transparent,
            ),
            child: notifier.consentAcceptedTerms
                ? Icon(LucideIcons.check, size: 17, color: Colors.black)
                : null,
          ),
          8.horizontalSpace,
          Expanded(child: Text("I have read and agree to the above home access rules and authorize the vendor to perform the service as per my selections.", style: AppFonts.text14.regular.style)),
        ],
      ),
    );
  }


  Widget _buildBottomButtons(BuildContext context, QuotationListNotifier notifier) {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            height: 44,
            onPressed: notifier.consentSubmitting ? null : () => Navigator.pop(context),
            backgroundColor: AppColors.white,
            borderColor: AppColors.textPrimary,
            textStyle: AppFonts.text14.regular.style,
            text: 'Back',
          ),
        ),
        10.horizontalSpace,
        Expanded(
          child: CustomButton(
            height: 44,
            onPressed: notifier.consentSubmitting
                ? null
                : () => notifier.submitBookingConsent(
              context,
              jobId: jobId ?? 0,
              quotationRequestId: quotationRequestId ?? 0,
              quotationResponseId: quotationResponseId ?? 0,
              vendorId: vendorId ?? 0,
              initialNote: initialNote,
              vendorName: vendorName,
            ),
            backgroundColor: AppColors.primary,
            borderColor: AppColors.primary,
            textStyle: AppFonts.text14.semiBold.white.style,
            text: notifier.consentSubmitting ? 'Processing...' : 'Confirm Booking',
          ),
        ),
      ],
    );
  }
}