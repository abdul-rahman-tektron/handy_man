import 'package:flutter/services.dart';
import 'package:handy_man/core/model/customer/payment/payment_detail_response.dart';
import 'package:handy_man/modules/customer/jobs/widgets/payment/payment_notifier.dart';
import 'package:handy_man/res/colors.dart';
import 'package:handy_man/res/fonts.dart';
import 'package:handy_man/res/styles.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/helpers/common_utils.dart';
import 'package:handy_man/utils/helpers/toast_helper.dart';
import 'package:handy_man/utils/widgets/custom_app_bar.dart';
import 'package:handy_man/utils/widgets/custom_buttons.dart';
import 'package:handy_man/utils/widgets/custom_checkbox.dart';
import 'package:handy_man/utils/widgets/custom_drawer.dart';
import 'package:handy_man/utils/widgets/custom_textfields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

class PaymentScreen extends StatelessWidget {
  final int? jobId;
  final int? vendorId;

  PaymentScreen({super.key, this.jobId, this.vendorId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PaymentNotifier(jobId, vendorId),
      child: Consumer<PaymentNotifier>(
        builder: (context, paymentNotifier, child) {
          return buildBody(context, paymentNotifier);
        },
      ),
    );
  }

  Widget buildBody(BuildContext context, PaymentNotifier paymentNotifier) {
    return Scaffold(
      appBar: CustomAppBar(),
      drawer: CustomDrawer(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildServiceDetails(context, paymentNotifier),
            buildPriceBreakdown(context, paymentNotifier),
            buildPromoCodeField(context, paymentNotifier),
            buildPaymentMethod(context, paymentNotifier),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
              child: Divider(),
            ),
            if (paymentNotifier.selectedPaymentMethod?.isCard ?? false)
              buildCardDetails(context, paymentNotifier),
            if (paymentNotifier.selectedPaymentMethod?.isCard ?? false)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
                child: Divider(),
              ),
            buildContactInfo(context, paymentNotifier),
            buildTermsAndConditions(context, paymentNotifier),
            buildPayButton(context, paymentNotifier),
          ],
        ),
      ),
    );
  }

  Widget buildServiceDetails(BuildContext context, PaymentNotifier notifier) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: AppStyles.commonDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(context.locale.payment_service_details, style: AppFonts.text16.semiBold.style)),
              Text("#${jobId.toString()}", style: AppFonts.text14.regular.style),
            ],
          ),
          10.verticalSpace,
          _infoRow(context.locale.common_service_name, notifier.paymentDetail.job?.serviceName ?? ""),
          _infoRow("Assigned", notifier.paymentDetail.vendor?.name ?? ""),
          10.verticalSpace,
          _iconLabelRow(
            icon: LucideIcons.calendar,
            label: notifier.paymentDetail.job?.requestedDate?.formatDate() ?? "",
            bgColor: Color(0xffe7f3f9),
            iconColor: Colors.blue,
          ),
          5.verticalSpace,
          _iconLabelRow(
            icon: LucideIcons.mapPin,
            label: notifier.paymentDetail.customer?.address ?? "",
            bgColor: Color(0xfffdf5e7),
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

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label, style: AppFonts.text14.regular.style)),
          Expanded(child: Text(value, style: AppFonts.text14.bold.style)),
        ],
      ),
    );
  }

  Widget _infoPriceRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label, style: AppFonts.text14.regular.style)),
          Text(value, style: AppFonts.text14.bold.style),
        ],
      ),
    );
  }

  Widget buildPriceBreakdown(BuildContext context, PaymentNotifier notifier) {
    final items  = notifier.paymentDetail.lineItems ?? const <LineItem>[];

    // compute locally (prefer BE totals if you REALLY trust them, but you asked to do it from your end)
    final subTotal = _subTotalFromItems(items);
    final vatTotal = _vatFromItems(items);
    final grand    = subTotal + vatTotal;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.locale.payment_price_breakdown, style: AppFonts.text16.semiBold.style),
          10.verticalSpace,

          // Each line shows pre-VAT using qty==0 rule
          ...items.map((item) {
            final q = (item.quantity ?? 0);
            final desc = (q > 0 && (item.rate ?? 0) > 0)
                ? "${item.description ?? ''} (x${q.toStringAsFixed(0)})"
                : (item.description ?? '');
            final preVatLine = _linePreVat(item);
            return _infoPriceRow(desc, money(preVatLine));
          }),

          const Divider(),

          _infoPriceRow(context.locale.payment_subtotal, money(subTotal)),
          _infoPriceRow(context.locale.payment_vat, money(vatTotal)),

          const Divider(),
          _infoPriceRow(context.locale.payment_total, money(grand)),
        ],
      ),
    );
  }

  num _linePreVat(LineItem it) {
    final q = it.quantity ?? 0;
    if (q == 0) {
      // qty==0 → take rate
      return it.rate ?? 0;
    }
    // qty>0 → prefer amount, else rate*qty
    if (it.amount != null) return it.amount!;
    return (it.rate ?? 0) * q;
  }

  num _subTotalFromItems(List<LineItem> items) =>
      items.fold<num>(0, (s, it) => s + _linePreVat(it));

  num _vatFromItems(List<LineItem> items) =>
      items.fold<num>(0, (s, it) => s + (it.vat ?? 0));

  Widget buildPromoCodeField(BuildContext context, PaymentNotifier notifier) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: CustomTextField(
              controller: notifier.promoCodeController,
              fieldName: context.locale.payment_promo_code,
              skipValidation: true,
            ),
          ),

          10.horizontalSpace,
          CustomButton(
            onPressed: () {},
            fullWidth: false,
            backgroundColor: AppColors.white,
            borderColor: AppColors.secondary,
            textStyle: AppFonts.text14.regular.style,
            text: context.locale.payment_apply,
            height: 50,
          ),
        ],
      ),
    );
  }

  Widget buildPaymentMethod(BuildContext context, PaymentNotifier notifier) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.locale.payment_method, style: AppFonts.text16.semiBold.style),
          15.verticalSpace,

          Column(
            children: notifier.paymentMethods.map((method) {
              final isSelected = notifier.isSelected(method);

              return GestureDetector(
                onTap: () => notifier.selectPaymentMethod(method),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(12.w),
                  decoration: isSelected
                      ? AppStyles.commonDecoration.copyWith(
                          border: Border.all(color: AppColors.primary, width: 1),
                        )
                      : AppStyles.commonDecoration,
                  child: Row(
                    children: [
                      CustomRoundCheckbox(
                        value: isSelected,
                        onChanged: (_) => notifier.selectPaymentMethod(method),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(method.name, style: AppFonts.text14.regular.style)),
                      if (method.iconUrls != null)
                        Row(
                          children: method.iconUrls!.map((icon) {
                            return Image.asset(icon, width: 50, fit: BoxFit.contain);
                          }).toList(),
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget buildCardDetails(BuildContext context, PaymentNotifier notifier) {
    String _cardTypeLabel(CardType type) {
      switch (type) {
        case CardType.visa:
          return "VISA";
        case CardType.masterCard:
          return "MasterCard";
        case CardType.americanExpress:
          return "American Express";
        case CardType.discover:
          return "Discover";
        case CardType.unknown:
        default:
          return "";
      }
    }

    final cardTypeLabel = _cardTypeLabel(notifier.cardType);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.locale.payment_card_details,
            style: AppFonts.text16.semiBold.style,
          ),
          15.verticalSpace,

          // Card number + card type
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: notifier.cardNumberController,
                  fieldName: context.locale.payment_card_number,
                  skipValidation: true,
                  keyboardType: TextInputType.number,
                  hintText: "XXXX XXXX XXXX XXXX",
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(19),
                    CardNumberInputFormatter(),
                  ],
                  onChanged: (value) => notifier.onCardNumberChanged(value),
                ),
              ),
              if (cardTypeLabel.isNotEmpty) ...[
                10.horizontalSpace,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.4),
                      width: 0.8,
                    ),
                  ),
                  child: Text(
                    cardTypeLabel,
                    style: AppFonts.text12.medium.style,
                  ),
                ),
              ],
            ],
          ),

          if (notifier.cardNumberError != null) ...[
            4.verticalSpace,
            Text(
              notifier.cardNumberError!,
              style: AppFonts.text12.regular.style.copyWith(color: AppColors.error),
            ),
          ],

          10.verticalSpace,

          Row(
            children: [
              // Expiry date: MM/YY with auto "/"
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      controller: notifier.expiryDateController,
                      fieldName: context.locale.payment_expiry_date,
                      hintText: 'MM/YY',
                      skipValidation: true,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        ExpiryDateTextInputFormatter(),
                      ],
                      onChanged: (value) => notifier.onExpiryChanged(value),
                    ),
                    if (notifier.expiryError != null) ...[
                      4.verticalSpace,
                      Text(
                        notifier.expiryError!,
                        style: AppFonts.text12.regular.style.copyWith(color: AppColors.error),
                      ),
                    ],
                  ],
                ),
              ),
              10.horizontalSpace,

              // CVV: numeric, 3–4 digits, masked as ***
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      controller: notifier.cvvController,
                      fieldName: context.locale.payment_cvv,
                      hintText: "***",
                      skipValidation: true,
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        // store real digits
                        final digits = value.replaceAll('*', '');
                        notifier.realCvv = digits;
                        notifier.onCvvChanged(value);
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                        CvvMaskInputFormatter(),
                      ],
                    ),
                    if (notifier.cvvError != null) ...[
                      4.verticalSpace,
                      Text(
                        notifier.cvvError!,
                        style: AppFonts.text12.regular.style.copyWith(color: AppColors.error),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),

          10.verticalSpace,

          // Cardholder name
          CustomTextField(
            controller: notifier.cardHolderNameController,
            fieldName: context.locale.payment_cardholder_name,
            skipValidation: true,
          ),

          15.verticalSpace,
          // GestureDetector(
          //   onTap: () => notifier.toggleSaveCard(),
          //   child: Row(
          //     children: [
          //       10.horizontalSpace,
          //       Container(
          //         width: 20,
          //         height: 20,
          //         decoration: BoxDecoration(
          //           border: Border.all(color: AppColors.primary, width: 1.5),
          //           borderRadius: BorderRadius.circular(6),
          //           color: notifier.saveCard ? AppColors.white : Colors.transparent,
          //         ),
          //         child: notifier.saveCard ? Icon(LucideIcons.check, size: 17, color: Colors.black) : null,
          //       ),
          //       10.horizontalSpace,
          //       Text("Save this card for future use"),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget buildContactInfo(BuildContext context, PaymentNotifier notifier) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      decoration: AppStyles.commonDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.locale.payment_contact_info, style: AppFonts.text16.semiBold.style),
          10.verticalSpace,
          _infoRow(context.locale.payment_phone_number, notifier.paymentDetail.vendor?.phone ?? ""),
          _infoRow(context.locale.payment_email_address, notifier.paymentDetail.vendor?.email ?? ""),
        ],
      ),
    );
  }

  Widget buildTermsAndConditions(BuildContext context, PaymentNotifier notifier) {
    final isExpanded = notifier.isTermsExpanded;

    final termsList = [
      context.locale.payment_terms_1,
      context.locale.payment_terms_2,
      // "If you choose to save your card, your details will be securely encrypted and stored in compliance with PCI-DSS standards.",
      context.locale.payment_terms_3,
      context.locale.payment_terms_4,
      context.locale.payment_terms_5,
      context.locale.payment_terms_6,
    ];

    final visibleItems = isExpanded ? termsList : termsList.take(3);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      decoration: AppStyles.commonDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...visibleItems.map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("• ", style: TextStyle(fontSize: 14)),
                  Expanded(child: Text(item, style: AppFonts.text14.regular.style)),
                ],
              ),
            ),
          ),
          5.verticalSpace,
          InkWell(
            onTap: notifier.toggleTermsExpanded,
            child: Text(
              isExpanded ? context.locale.payment_show_less : context.locale.payment_show_more,
              style: AppFonts.text14.medium.style.copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  final _aed = NumberFormat.currency(locale: 'en_AE', name: 'AED ', decimalDigits: 2);
  String money(num? v) => _aed.format((v ?? 0).toDouble());

  Widget buildPayButton(BuildContext context, PaymentNotifier notifier) {
    final items  = notifier.paymentDetail.lineItems ?? const <LineItem>[];
    final subTotal = _subTotalFromItems(items);
    final vatTotal = _vatFromItems(items);
    final grand    = subTotal + vatTotal;

    return Padding(
      padding: EdgeInsets.all(15.w),
      child: CustomButton(
        isLoading: notifier.isLoading,
        onPressed: () async {
          if (notifier.selectedPaymentMethod?.isCard ?? false) {
            if (!notifier.validateCardForm()) {
              ToastHelper.showError("Please fix card details"); // or your existing toast/snackbar helper
              return;
            }
          }

          notifier.apiCreatePayment(context, overrideGrandTotal: grand.toDouble());
        },
        text: context.locale.payment_pay_cta(money(grand)),
      ),
    );
  }
}


class ExpiryDateTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    var text = newValue.text.replaceAll('/', '');

    if (text.length > 4) {
      text = text.substring(0, 4);
    }

    String formatted = text;
    if (text.length >= 3) {
      formatted = text.substring(0, 2) + '/' + text.substring(2);
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String digitsOnly = newValue.text.replaceAll(' ', '');

    if (digitsOnly.length > 16) {
      digitsOnly = digitsOnly.substring(0, 16);
    }

    // Group into 4-digit blocks
    StringBuffer buffer = StringBuffer();
    for (int i = 0; i < digitsOnly.length; i++) {
      buffer.write(digitsOnly[i]);
      if ((i + 1) % 4 == 0 && i + 1 != digitsOnly.length) {
        buffer.write(' ');
      }
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class CvvMaskInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final oldLen = oldValue.text.length;
    final newLen = newValue.text.length;

    int desiredLen = oldLen;
    if (newLen > oldLen) {
      desiredLen = (oldLen + 1).clamp(0, 4);
    } else if (newLen < oldLen) {
      desiredLen = (oldLen - 1).clamp(0, 4);
    }

    final masked = "*" * desiredLen;
    return TextEditingValue(
      text: masked,
      selection: TextSelection.collapsed(offset: masked.length),
    );
  }
}