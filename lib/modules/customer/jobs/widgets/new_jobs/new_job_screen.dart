import 'package:handy_man/core/model/common/dropdown/service_dropdown_response.dart';
import 'package:handy_man/modules/customer/jobs/widgets/new_jobs/new_job_notifier.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/widgets/custom_app_bar.dart';
import 'package:handy_man/utils/widgets/custom_buttons.dart';
import 'package:handy_man/utils/widgets/custom_choice_chip.dart';
import 'package:handy_man/utils/widgets/custom_drawer.dart';
import 'package:handy_man/utils/widgets/custom_textfields.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

class NewJobScreen extends StatelessWidget {
  final int? vendorId;
  final String? vendorName;
  final String? serviceName;

  const NewJobScreen({
    super.key,
    this.vendorId,
    this.vendorName,
    this.serviceName,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NewJobNotifier(vendorId, vendorName, serviceName),
      child: const _NewJobView(),
    );
  }
}

class _NewJobView extends StatelessWidget {
  const _NewJobView();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NewJobNotifier>();

    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(),
        drawer: CustomDrawer(),
        bottomNavigationBar: _bottomBar(context, vm),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: vm.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _pillHeader(vm),
                const SizedBox(height: 12),
                _stepContent(context, vm),
                if (vm.step == 2) const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- UI Pieces ----------------

  Widget _pillHeader(NewJobNotifier vm) {
    const labels = ["Category", "Service Type", "Details"];
    return Row(
      children: List.generate(labels.length, (i) {
        final active = i == vm.step;
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            margin: EdgeInsets.only(right: i == labels.length - 1 ? 0 : 8),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: active ? AppColors.primary.withOpacity(0.08) : AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: active ? AppColors.primary : Colors.black.withOpacity(0.06),
              ),
            ),
            child: Center(
              child: Text(
                labels[i],
                style: active ? AppFonts.text14.semiBold.style : AppFonts.text14.regular.grey.style,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _stepContent(BuildContext context, NewJobNotifier vm) {
    switch (vm.step) {
      case 0:
        return _categoryStep(vm);
      case 1:
        return _workTypeStep(context, vm);
      default:
        return _detailsStep(context, vm);
    }
  }

  // STEP 1 — Category
  Widget _categoryStep(NewJobNotifier vm) {
    return _contentCard(
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: NewJobNotifier.kCategories.map((c) {
          final selected = vm.chosenCategory == c;
          final icon = vm.kCategoryIcons[c] ?? LucideIcons.sparkles;
          return _CategoryChip(
            label: c,
            icon: icon,
            selected: selected,
            onTap: () => vm.selectCategory(c),
          );
        }).toList(),
      ),
    );
  }

  // STEP 2 — Work Type (two boxes)
  Widget _workTypeStep(BuildContext context, NewJobNotifier vm) {
    final types = vm.currentWorkTypes();
    final showSub = vm.chosenCategory == "Auto Repair" && vm.chosenWorkType != null;
    final subTypes = vm.currentSubWorkTypes();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Box 1: Work Type
        _contentCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.locale.selectServiceType, style: AppFonts.text14.semiBold.style),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: types.map((t) {
                  final selected = vm.chosenWorkType == t;
                  return CustomChoiceChip(
                    label: t,
                    selected: selected,
                    onSelected: (_) => vm.selectWorkType(t),
                  );
                }).toList(),
              ),
            ],
          ),
        ),

        if (showSub) const SizedBox(height: 12),

        // Box 2: Specific Work (Auto Repair)
        if (showSub)
          _contentCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.locale.selectSpecificService, style: AppFonts.text16.semiBold.style),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: subTypes.map((s) {
                    final selected = vm.chosenSubWorkType == s;
                    return CustomChoiceChip(
                      label: s,
                      selected: selected,
                      onSelected: (_) => vm.selectSubWorkType(s),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // STEP 3 — Details
  Widget _detailsStep(BuildContext context, NewJobNotifier vm) {
    return _contentCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (vm.serviceController.text.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(vm.serviceController.text, style: AppFonts.text14.semiBold.style),
            ),

          // Date & time (uses your custom field picker flow)
          CustomTextField(
            controller: vm.expectedDateController,
            fieldName: context.locale.preferredDateTime,
            keyboardType: TextInputType.datetime,
            startDate: DateTime.now(),
            initialDate: DateTime.now(),
            needTime: true,
            hintText: context.locale.select,
          ),
          const SizedBox(height: 20),

          // Phone
          Row(
            children: [
              SizedBox(
                width: 65,
                child: CustomTextField(
                  controller: TextEditingController(text: "+971"),
                  fieldName: "",
                  isEnable: false,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CustomTextField(
                  controller: vm.mobileNumberController,
                  fieldName: context.locale.common_mobile_number,
                  keyboardType: TextInputType.phone,
                  hintText: "5x xxx xxxx",
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Priority (chips)
          _priorityChips(context, vm),

          const SizedBox(height: 20),

          // Description
          CustomTextField(
            controller: vm.remarksController,
            fieldName: context.locale.common_job_description,
            isMaxLines: true,
            hintText: context.locale.jobDescriptionHint,
          ),

          const SizedBox(height: 8),

          // Attachment
          Row(
            children: [
              Expanded(
                child: Text(
                  vm.uploadedFileName ?? context.locale.addMediaOptional,
                  overflow: TextOverflow.ellipsis,
                  style: AppFonts.text14.regular.grey.style,
                ),
              ),
              TextButton(onPressed: vm.pickImageOrVideo, child: Text(context.locale.common_upload)),
            ],
          ),
          if (vm.uploadedFileName != null) const SizedBox(height: 6),
          if (vm.uploadedFileName != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.backgroundSecondary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.attachment, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      vm.uploadedFileName ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.text12.regular.style,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () {
                      vm.uploadedFile = null;
                      vm.uploadedFileName = null;
                    },
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // Bottom CTA bar (uses notifier for nav/validation/mapping)
  Widget _bottomBar(BuildContext context, NewJobNotifier vm) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: Colors.black.withOpacity(0.06))),
      ),
      child: Row(
        children: [
          if (vm.step > 0)
            CustomButton(
              onPressed: vm.backStep,
              text: context.locale.common_back,
              backgroundColor: AppColors.white,
              borderColor: AppColors.primary,
              fullWidth: false,
              textStyle: AppFonts.text14.regular.primary.style,
            ),
          if (vm.step > 0) const SizedBox(width: 8),
          Expanded(
            child: CustomButton(
              text: vm.step < 2 ? context.locale.common_next : context.locale.top_vendors_proceed,
              onPressed: () {
                if (vm.step < 2) {
                  vm.tryMapSelectionAndNext(context);
                } else {
                  vm.submitServiceRequest(context);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  // Priority chips block
  Widget _priorityChips(BuildContext context, NewJobNotifier vm) {
    final items = vm.priorityDropdownData;
    final selected = vm.priorityController.text;
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.locale.common_priority, style: AppFonts.text14.semiBold.style),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((p) {
            final label = p.name ?? "";
            final isSelected = selected == label;
            return CustomChoiceChip(
              label: label,
              selected: isSelected,
              onSelected: (_) {
                vm.priorityController.text = label;
                vm.setPriority(p);
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  // Soft card wrapper
  Widget _contentCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: child,
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: 6),
            Text(label, style: AppFonts.text12.semiBold.style.copyWith(color: fg)),
          ],
        ),
      ),
    );
  }
}