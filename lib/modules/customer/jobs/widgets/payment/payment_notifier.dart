import 'package:handy_man/core/base/base_notifier.dart';
import 'package:handy_man/core/model/common/error/common_response.dart';
import 'package:handy_man/core/model/customer/job/job_status_tracking/update_job_status_request.dart';
import 'package:handy_man/core/model/customer/payment/create_payment/create_payment_request.dart';
import 'package:handy_man/core/model/customer/payment/create_payment/create_payment_response.dart';
import 'package:handy_man/core/model/customer/payment/payment_detail_request.dart';
import 'package:handy_man/core/model/customer/payment/payment_detail_response.dart';
import 'package:handy_man/core/remote/services/common_repository.dart';
import 'package:handy_man/core/remote/services/customer/customer_jobs_repository.dart';
import 'package:handy_man/res/images.dart';
import 'package:handy_man/utils/helpers/common_utils.dart';
import 'package:handy_man/utils/helpers/toast_helper.dart';
import 'package:handy_man/utils/router/routes.dart';
import 'package:flutter/material.dart';

class PaymentNotifier extends BaseChangeNotifier {
  bool saveCard = false;

  PaymentMethod? selectedPaymentMethod;

  int? jobId;
  int? vendorId;
  CardType cardType = CardType.unknown;
  String? cardNumberError;
  String? expiryError;
  String? cvvError;

  String realCvv = '';

  PaymentDetailResponse paymentDetail = PaymentDetailResponse();

  List<PaymentMethod> paymentMethods = [
    PaymentMethod(
      id: 1,
      name: "Apple Pay / Google Pay",
      iconUrls: [AppImages.applePay, AppImages.googlePay],
      isCard: false,
    ),
    // PaymentMethod(
    //   id: 5,
    //   name: "Cash",
    //   isCard: false,
    // ),
    PaymentMethod(
      id: 2,
      name: "Credit / Debit Card",
      isCard: true,
    ),
    // PaymentMethod(
    //   id: 3,
    //   name: "Tabby",
    //   iconUrls: [AppImages.tabby],
    //   isCard: false,
    // ),
    // PaymentMethod(
    //   id: 4,
    //   name: "Tamara",
    //   iconUrls: [AppImages.tamara],
    //   isCard: false,
    // ),
  ];

  PaymentNotifier(this.jobId, this.vendorId) {
    initializeData();
  }

  initializeData() async {
    await loadUserData();
    await apiPaymentDetails();
  }

  // PaymentNotifier.apiPaymentDetails()
  Future<void> apiPaymentDetails() async {
    try {
      final result = await CustomerJobsRepository.instance.apiPaymentDetail(
        PaymentDetailRequest(vendorId: vendorId, jobId: jobId),
      );

      // result could be a raw Map, or already a PaymentDetailResponse
      if (result is PaymentDetailResponse) {
        paymentDetail = result;
      } else if (result is Map<String, dynamic>) {
        paymentDetail = PaymentDetailResponse.fromJson(result);
      } else if (result is String) {
        paymentDetail = paymentDetailResponseFromJson(result);
      } else {
        // Try to access response.data if repository returns a network wrapper
        final data = (result as dynamic)?.data;
        if (data is Map<String, dynamic>) {
          paymentDetail = PaymentDetailResponse.fromJson({'data': data});
        } else {
          throw Exception('Unsupported payment detail response type');
        }
      }
    } catch (e) {
      print("result error");
      print(e);
      ToastHelper.showError('An error occurred. Please try again.');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  final promoCodeController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  final cardHolderNameController = TextEditingController();

  CardType detectCardType(String cardNumber) {
    if (cardNumber.isEmpty) return CardType.unknown;

    if (cardNumber.startsWith('4')) {
      return CardType.visa;
    }

    // MasterCard: 51–55 or 2221–2720
    final firstTwo = int.tryParse(cardNumber.substring(0, (cardNumber.length >= 2) ? 2 : 1) ?? '');
    final firstFour = int.tryParse(cardNumber.substring(0, (cardNumber.length >= 4) ? 4 : 1) ?? '');

    if (firstTwo != null && (firstTwo >= 51 && firstTwo <= 55)) {
      return CardType.masterCard;
    }
    if (firstFour != null && (firstFour >= 2221 && firstFour <= 2720)) {
      return CardType.masterCard;
    }

    // American Express: 34, 37
    if (cardNumber.startsWith('34') || cardNumber.startsWith('37')) {
      return CardType.americanExpress;
    }

    // Discover (basic patterns)
    if (cardNumber.startsWith('6011') ||
        cardNumber.startsWith('65') ||
        (firstTwo != null && (firstTwo >= 64 && firstTwo <= 65))) {
      return CardType.discover;
    }

    return CardType.unknown;
  }

  bool _luhnCheck(String cardNumber) {
    int sum = 0;
    bool alternate = false;

    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int n = int.parse(cardNumber[i]);
      if (alternate) {
        n *= 2;
        if (n > 9) {
          n = (n % 10) + 1;
        }
      }
      sum += n;
      alternate = !alternate;
    }
    return (sum % 10 == 0);
  }

  String? validateCardNumber(String input) {
    if (input.isEmpty) {
      return "Please enter card number";
    }

    if (input.length < 12) {
      return "Card number is too short";
    }

    if (!_luhnCheck(input)) {
      return "Invalid card number";
    }

    return null; // valid
  }

  String? validateExpiry(String input) {
    if (input.isEmpty) {
      return "Please enter expiry date";
    }

    if (!RegExp(r'^\d{2}/\d{2}$').hasMatch(input)) {
      return "Invalid format (MM/YY)";
    }

    final parts = input.split('/');
    final month = int.tryParse(parts[0]) ?? 0;
    final yearTwoDigits = int.tryParse(parts[1]) ?? 0;

    if (month < 1 || month > 12) {
      return "Invalid month";
    }

    // convert YY → YYYY (assume 2000–2099)
    final now = DateTime.now();
    final currentYearTwoDigits = now.year % 100;
    final fullYear = 2000 + yearTwoDigits;

    // card expires at end of that month
    final cardExpiry = DateTime(fullYear, month + 1, 0);
    final today = DateTime(now.year, now.month, now.day);

    if (cardExpiry.isBefore(today)) {
      return "Card has expired";
    }

    // Optional: reject too far future (more than 20 years)
    if (fullYear > now.year + 20) {
      return "Invalid expiry year";
    }

    return null;
  }

  String? validateCvv(String digits) {
    if (digits.isEmpty) {
      return "Please enter CVV";
    }

    final len = digits.length;

    if (cardType == CardType.americanExpress) {
      if (len != 4) return "CVV must be 4 digits";
    } else {
      if (len != 3) return "CVV must be 3 digits";
    }

    return null;
  }

  void onCardNumberChanged(String maskedValue) {
    final digits = maskedValue.replaceAll(' ', '');
    cardType = detectCardType(digits);
    cardNumberError = validateCardNumber(digits);
    notifyListeners();
  }

  void onExpiryChanged(String value) {
    expiryError = validateExpiry(value);
    notifyListeners();
  }

  void onCvvChanged(String maskedValue) {
    // realCvv updated from UI onChanged (digits only)
    cvvError = validateCvv(realCvv);
    notifyListeners();
  }

  bool isTermsExpanded = false;

  void toggleTermsExpanded() {
    isTermsExpanded = !isTermsExpanded;
    notifyListeners();
  }

  void selectPaymentMethod(PaymentMethod method) {
    selectedPaymentMethod = method;
    notifyListeners();
  }

  bool isSelected(PaymentMethod method) {
    return selectedPaymentMethod?.id == method.id;
  }

  void toggleSaveCard() {
    saveCard = !saveCard;
    notifyListeners();
  }

  Future<void> apiUpdateJobStatus(BuildContext context, int? statusId) async {
    if (statusId == null) return;
    try {
      notifyListeners();
      final parsed = await CommonRepository.instance.apiUpdateJobStatus(
        UpdateJobStatusRequest(jobId: jobId, statusId: statusId, createdBy: userData?.name ?? "", vendorId: userData?.customerId ?? 0),
      );

      if (parsed is CommonResponse && parsed.success == true) {
        // ToastHelper.showSuccess("Status updated to: ${AppStatus.fromId(statusId ?? 0)?.name ?? ""}");
        Navigator.pushNamed(context, AppRoutes.feedback, arguments: jobId);
      }
    } catch (e) {
      ToastHelper.showError('Error updating status: $e');
    } finally {
      notifyListeners();
    }
  }

  bool validateCardForm() {
    final cardDigits = cardNumberController.text.replaceAll(' ', '');
    cardType = detectCardType(cardDigits);
    cardNumberError = validateCardNumber(cardDigits);
    expiryError = validateExpiry(expiryDateController.text);
    cvvError = validateCvv(realCvv);

    notifyListeners();

    return cardNumberError == null &&
        expiryError == null &&
        cvvError == null &&
        cardHolderNameController.text.trim().isNotEmpty;
  }

  Future<void> apiCreatePayment(BuildContext context, {double? overrideGrandTotal}) async {
    try {
      // If the API total looks off, use local computed grand total
      final computedItems = paymentDetail.lineItems ?? const <LineItem>[];
      num _linePreVatLocal(LineItem it) {
        final q = it.quantity ?? 0;
        if (q == 0) return it.rate ?? 0;
        if (it.amount != null) return it.amount!;
        return (it.rate ?? 0) * q;
      }
      final subTotal = computedItems.fold<num>(0, (s, it) => s + _linePreVatLocal(it));
      final vatTotal = computedItems.fold<num>(0, (s, it) => s + (it.vat ?? 0));
      final localGrand = (subTotal + vatTotal).toDouble();

      final request = CreatePaymentRequest(
        paymentIdentity: selectedPaymentMethod?.id ?? 0,
        quotationId: jobId,
        amountFrom: userData?.customerId ?? 0,
        amountTo: vendorId,
        jobId: jobId,
        amount: overrideGrandTotal ?? // prefer UI’s computed if provided
            (paymentDetail.totals?.grandTotal)?.toDouble() ??
            localGrand, // fallback to local computation
        mode: selectedPaymentMethod?.name ?? "Payment",
        type: selectedPaymentMethod?.name ?? "Payment",
        transactionDate: DateTime.now(),
        referenceNumber: DateTime.now().millisecondsSinceEpoch.toString(),
        referenceType: selectedPaymentMethod?.name ?? "Cash",
      );

      final result = await CustomerJobsRepository.instance.apiCreatePayment(request);
      await _handleCreatedPaymentSuccess(result, context);
    } catch (e) {
      print("result error");
      print(e);
      ToastHelper.showError('An error occurred. Please try again.');
      notifyListeners();
    }
  }

  Future<void> _handleCreatedPaymentSuccess(dynamic result, BuildContext context) async {

    if(result is CreatePaymentResponse) {
      ToastHelper.showSuccess(result.message ?? "Success");
      await apiUpdateJobStatus(context, AppStatus.paymentCompleted.id);
    } else {
      ToastHelper.showError("Something Went Wrong");
    }
  }
}

class PaymentMethod {
  final int id;
  final String name;
  final List<String>? iconUrls;
  final bool isCard;

  PaymentMethod({
    required this.id,
    required this.name,
    this.iconUrls,
    required this.isCard,
  });
}


enum CardType {
  visa,
  masterCard,
  americanExpress,
  discover,
  unknown,
}