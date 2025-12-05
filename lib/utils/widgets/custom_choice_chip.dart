import 'package:flutter/material.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';

class CustomChoiceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final bool dense;              // smaller height/padding
  final bool disabled;           // greys it out
  final Widget? leading;         // optional icon/avatar

  const CustomChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    this.dense = true,
    this.disabled = false,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final baseText = dense ? AppFonts.text12.semiBold.style : AppFonts.text14.semiBold.style;

    final Color bg = disabled
        ? Colors.black.withOpacity(0.04)
        : selected
        ? AppColors.primary
        : AppColors.background;

    final Color fg = disabled
        ? AppColors.textPrimary.withOpacity(0.35)
        : selected
        ? Colors.white
        : AppColors.textPrimary;

    final Color border = disabled
        ? Colors.black.withOpacity(0.05)
        : selected
        ? AppColors.primary
        : Colors.black.withOpacity(0.08);

    final EdgeInsets pad = dense
        ? const EdgeInsets.symmetric(horizontal: 10, vertical: 6)
        : const EdgeInsets.symmetric(horizontal: 12, vertical: 8);

    return Opacity(
      opacity: disabled ? 0.7 : 1,
      child: ChoiceChip(
        labelPadding: EdgeInsets.symmetric(horizontal: 5,vertical: 3),
        pressElevation: 0,
        showCheckmark: false,
        avatar: leading,
        label: Text(label, style: baseText.copyWith(color: fg)),
        selected: selected,
        onSelected: disabled ? null : onSelected,
        backgroundColor: AppColors.background,
        selectedColor: AppColors.primary,
        shape: StadiumBorder(side: BorderSide(color: border)),
        padding: pad,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        // We still set colors via Container decoration for unselected state:
        // Wrap ChoiceChip to enforce bg in both states.
        // But here we can rely on ChoiceChip props and theme:
        // To ensure exact bg, we wrap in a DecoratedBox:
        // (Uncomment if your theme overrides BG unexpectedly)
        // label: DecoratedBox(
        //   decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(50)),
        //   child: Padding(padding: pad, child: Text(label, style: baseText.copyWith(color: fg))),
        // ),
      ),
    );
  }
}