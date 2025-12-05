import 'dart:convert';

import 'package:handy_man/modules/customer/explore/service_details/service_details_notifier.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/res/images.dart';
import 'package:handy_man/res/styles.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/helpers/loader.dart';
import 'package:handy_man/utils/helpers/rating_star_helper.dart';
import 'package:handy_man/utils/router/routes.dart';
import 'package:handy_man/utils/widgets/custom_app_bar.dart';
import 'package:handy_man/utils/widgets/custom_buttons.dart';
import 'package:handy_man/utils/widgets/custom_drawer.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final int? serviceId;
  final int? vendorId;

  const ServiceDetailsScreen({super.key, this.serviceId, this.vendorId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ServiceDetailsNotifier(serviceId: serviceId, vendorId:  vendorId),
      child: Consumer<ServiceDetailsNotifier>(
        builder: (context, notifier, child) {
          return LoadingOverlay<ServiceDetailsNotifier>(
            child: buildBody(context, notifier),
          );
        },
      ),
    );
  }

  Widget buildBody(BuildContext context, ServiceDetailsNotifier notifier) {
    return Scaffold(
      appBar: CustomAppBar(),
      drawer: CustomDrawer(),
      persistentFooterButtons: [submitButton(context, notifier)],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            headerSection(context, notifier),
            20.verticalSpace,
            serviceVendorInfoSection(context, notifier),
            12.verticalSpace,
            serviceTypeSection(context, notifier),
            if ((notifier.selectedServiceType ?? '').isNotEmpty) ...[
              12.verticalSpace,
              subCategorySection(context, notifier),
            ],
            20.verticalSpace,
            serviceDescriptionSection(context, notifier),
            12.verticalSpace,
            gallerySection(context, notifier),
            12.verticalSpace,
            faqSection(context, notifier),
            12.verticalSpace,
            reviewSection(context, notifier),
            10.verticalSpace,
          ],
        ),
      ),
    );
  }

  Widget headerSection(BuildContext context, ServiceDetailsNotifier notifier) {
    final vendor = (notifier.serviceDetail?.vendors?.isNotEmpty ?? false)
        ? notifier.serviceDetail!.vendors!.first
        : null;

    final double ratingVal = vendor?.totalRating ?? 0;
    final String status = RatingStarHelper.getStatus(ratingVal);
    final Color statusColor = RatingStarHelper.getStatusColor(notifier.rating);

    final heroImage = notifier.safeBase64(notifier.serviceDetail?.serviceImage, const AssetImage(AppImages.acRepair));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              height: 180.h,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: heroImage,
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
                ),
              ),
            ),
            Positioned(
              top: 0, left: 15,
              child: Image.asset(AppImages.logo, height: 70.h, width: 70.w),
            ),
          ],
        ),
        15.verticalSpace,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (vendor != null) ...[
                Text(vendor.vendorName ?? "", style: AppFonts.text14.regular.style),
              ],
              Text(
                vendor?.serviceName ?? notifier.serviceDetail?.serviceName ?? "",
                style: AppFonts.text20.semiBold.style,
              ),
              8.verticalSpace,
              Row(
                children: [
                  RatingStarHelper.buildRatingStars(rating: ratingVal),
                  3.horizontalSpace,
                  Text("${ratingVal.toStringAsFixed(1)} · ", style: AppFonts.text14.regular.style),
                  Text("$status", style: AppFonts.text14.regular.style.copyWith(color: statusColor)),
                  Text(
                    " · ${context.locale.reviewsCount(vendor?.reviewCount ?? 0)}",
                    style: AppFonts.text14.regular.style,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget serviceVendorInfoSection(BuildContext context, ServiceDetailsNotifier notifier) {
    final vendor = (notifier.serviceDetail?.vendors?.isNotEmpty ?? false)
        ? notifier.serviceDetail!.vendors!.first
        : null;

    if (vendor == null) {
      // Nothing to show if no vendor came from API
      return const SizedBox.shrink();
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconLabelRow(
            icon: LucideIcons.mapPin,
            label: vendor.address ?? "",
            bgColor: const Color(0xffe7f3f9),
            iconColor: Colors.blue,
          ),
          10.verticalSpace,
          _iconLabelRow(
            icon: LucideIcons.mail,
            label: vendor.vendorEmail ?? "",
            bgColor: const Color(0xfffdf5e7),
            iconColor: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _iconLabelRow({
    required IconData icon,
    required String label,
    required Color bgColor,
    required Color iconColor,
  }) {
    return Row(
      children: [
        _iconBox(icon: icon, bgColor: bgColor, iconColor: iconColor),
        10.horizontalSpace,
        Expanded(child: Text(label, style: AppFonts.text14.regular.style)),
      ],
    );
  }

  Widget _iconBox({required IconData icon, required Color bgColor, required Color iconColor}) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(5)),
      child: Icon(icon, color: iconColor, size: 20),
    );
  }

  Widget serviceDescriptionSection(BuildContext context, ServiceDetailsNotifier notifier) {
    final String shortDesc = (notifier.description?.length ?? 0) > 150
        ? notifier.description?.substring(0, 150) ?? ""
        : notifier.description ?? "";

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.locale.description,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          10.verticalSpace,
          RichText(
            text: TextSpan(
              style: AppFonts.text14.regular.style,
              children: [
                TextSpan(
                  text: notifier.showFullDescription ? notifier.description : '$shortDesc...',
                ),
                if ((notifier.description?.length ?? 0) > 150)
                  TextSpan(
                    text: notifier.showFullDescription ? ' ${context.locale.showLess}' : ' ${context.locale.showMore}',
                    style: AppFonts.text14.semiBold.blue.style,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        notifier.toggleDescription();
                      },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget reviewSection(BuildContext context, ServiceDetailsNotifier notifier) {
    final vendor = notifier.serviceDetail?.vendors?.isNotEmpty == true
        ? notifier.serviceDetail!.vendors![0]
        : null;

    // Convert reviewCount list to Map<int,int>
    final Map<int, int> starCounts = {};
    for (var rc in notifier.serviceDetail?.reviewCount ?? []) {
      starCounts[rc.rating ?? 0] = rc.count ?? 0;
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(15.h),
            decoration: AppStyles.commonDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.locale.ratingsAndReviews,
                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                ),
                10.verticalSpace,
                buildRatingsSummary(
                  context,
                  notifier: notifier,
                  starCounts: starCounts,
                  overallRating: vendor?.totalRating ?? 0,
                  totalReviews: vendor?.reviewCount ?? 0,
                ),
              ],
            ),
          ),
          20.verticalSpace,
          ...(notifier.serviceDetail?.reviews ?? []).asMap().entries.map((entry) {
            final index = entry.key;
            final review = entry.value;

            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20.r,
                      backgroundImage: review.customerImage != null
                          ? MemoryImage(base64Decode(review.customerImage ?? ""))
                          : const AssetImage(AppImages.acRepair) as ImageProvider,
                    ),
                    10.horizontalSpace,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(review.customerName ?? "",
                                  style: const TextStyle(fontWeight: FontWeight.bold)),
                              5.horizontalSpace,
                              Text(
                                review.reviewDate != null
                                    ? context.locale.daysAgo(DateTime.now().difference(review.reviewDate!).inDays)
                                    : "",
                                style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                              ),
                            ],
                          ),
                          3.verticalSpace,
                          RatingStarHelper.buildRatingStars(rating: (review.rating ?? 0).toDouble()),
                          3.verticalSpace,
                          Text(review.feedback ?? "", style: TextStyle(fontSize: 13.sp)),
                        ],
                      ),
                    ),
                  ],
                ),
                if (index != (notifier.serviceDetail?.reviews?.length ?? 0) - 1) ...[
                  15.verticalSpace,
                  Divider(height: 1.h, color: Colors.grey.shade300),
                  15.verticalSpace,
                ],
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget buildRatingsSummary(BuildContext context, {
    required ServiceDetailsNotifier notifier,
    required Map<int, int> starCounts,
    required double overallRating,
    required int totalReviews,
  }) {
    int maxCount = starCounts.values.isEmpty
        ? 1
        : starCounts.values.reduce((a, b) => a > b ? a : b);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                int star = 5 - index;
                int count = starCounts[star] ?? 0;
                double progress = totalReviews == 0 ? 0 : count / totalReviews;

                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 25.w,
                        child: Text("$star★", style: AppFonts.text16.regular.style),
                      ),
                      5.horizontalSpace,
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 5.h,
                            backgroundColor: Colors.grey.shade300,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      5.horizontalSpace,
                      SizedBox(
                        width: 35.w,
                        child: Text("($count)", style: AppFonts.text14.regular.grey.style),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
          Container(
            width: 1.5.w,
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            color: Colors.grey.shade300,
          ),
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(overallRating.toStringAsFixed(1), style: AppFonts.text24.semiBold.style),
                RatingStarHelper.buildRatingStars(rating: overallRating),
                10.verticalSpace,
                Text(
                  context.locale.ratingsAndReviewsCount(totalReviews),
                  style: AppFonts.text14.regular.grey.style,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget submitButton(BuildContext context, ServiceDetailsNotifier notifier) {
    final vendor = (notifier.serviceDetail?.vendors?.isNotEmpty ?? false)
        ? notifier.serviceDetail!.vendors!.first
        : null;

    final bool canEnquire = vendor != null;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 3.h),
      child: Opacity(
        opacity: canEnquire ? 1.0 : 0.5,
        child: IgnorePointer(
          ignoring: !canEnquire,
          child: CustomButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.newServices,
                arguments: {
                  "vendorId": vendor?.vendorId ?? "",
                  "vendorName": vendor?.vendorName ?? "",
                  "serviceName": vendor?.serviceName ?? notifier.serviceDetail?.serviceName ?? "",
                },
              );
            },
            text: "Enquire Now",
          ),
        ),
      ),
    );
  }

  Widget serviceTypeSection(BuildContext context, ServiceDetailsNotifier notifier) {
    final types = notifier.serviceTypes;
    if (types.isEmpty) return const SizedBox.shrink();

    return _sectionCard(
      title: "Service Type",
      subtitle: "Choose what you need",
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: types.map((t) {
          final selected = notifier.selectedServiceType == t;
          return _chip(
            label: t,
            selected: selected,
            onTap: () => notifier.selectServiceType(t),
          );
        }).toList(),
      ),
    );
  }

  Widget subCategorySection(BuildContext context, ServiceDetailsNotifier notifier) {
    final subs = notifier.subCategoriesFor(notifier.selectedServiceType);
    if (subs.isEmpty) return const SizedBox.shrink();

    return _sectionCard(
      title: "Sub-category",
      subtitle: "Refine your request",
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: subs.map((s) {
          final selected = notifier.selectedSubCategory == s;
          return _chip(
            label: s,
            selected: selected,
            onTap: () => notifier.selectSubCategory(s),
          );
        }).toList(),
      ),
    );
  }

  Widget gallerySection(BuildContext context, ServiceDetailsNotifier notifier) {
    final imgs = notifier.galleryImages;
    if (imgs.isEmpty) return const SizedBox.shrink();

    return _sectionCard(
      title: "Gallery",
      child: SizedBox(
        height: 80,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: imgs.length,
          separatorBuilder: (_, __) => 8.horizontalSpace,
          itemBuilder: (_, i) => ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image(image: imgs[i], width: 120, height: 80, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }


  Widget faqSection(BuildContext context, ServiceDetailsNotifier notifier) {
    final faqs = notifier.faqs;
    if (faqs.isEmpty) return const SizedBox.shrink();

    return _sectionCard(
      title: "FAQs",
      child: Column(
        children: faqs.map((f) {
          return Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text(f.question, style: AppFonts.text14.semiBold.style),
              childrenPadding: const EdgeInsets.only(top: 2, bottom: 2),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(f.answer, style: AppFonts.text14.regular.grey.style),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _sectionCard({required String title, String? subtitle, required Widget child}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(14.w),
        decoration: AppStyles.commonDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppFonts.text16.semiBold.style),
            if (subtitle != null) ...[
              4.verticalSpace,
              Text(subtitle, style: AppFonts.text12.regular.grey.style),
            ],
            10.verticalSpace,
            child,
          ],
        ),
      ),
    );
  }

  Widget _chip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final bg = selected ? AppColors.primary : AppColors.background;
    final fg = selected ? Colors.white : AppColors.textPrimary;
    final border = selected ? AppColors.primary : Colors.black.withOpacity(0.08);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: border),
        ),
        child: Text(label, style: AppFonts.text12.semiBold.style.copyWith(color: fg)),
      ),
    );
  }
}
