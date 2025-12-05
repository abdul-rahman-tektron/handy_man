import 'package:handy_man/core/base/base_notifier.dart';
import 'package:handy_man/core/model/common/error/common_response.dart';
import 'package:handy_man/core/model/customer/job/create_job_booking_request.dart';
import 'package:handy_man/core/model/customer/job/create_job_booking_response.dart';
import 'package:handy_man/core/model/customer/job/job_status_tracking/update_job_status_request.dart';
import 'package:handy_man/core/model/customer/quotation/customer_response_reject_response.dart';
import 'package:handy_man/core/model/customer/quotation/customer_response_request.dart';
import 'package:handy_man/core/model/customer/quotation/customer_response_response.dart';
import 'package:handy_man/core/model/vendor/quotation_request/quotation_request_list_response.dart';
import 'package:handy_man/core/model/vendor/quotation_request/quotation_response_detail_response.dart';
import 'package:handy_man/core/remote/services/common_repository.dart';
import 'package:handy_man/core/remote/services/customer/customer_dashboard_repository.dart';
import 'package:handy_man/core/remote/services/customer/customer_jobs_repository.dart';
import 'package:handy_man/core/remote/services/vendor/vendor_quotation_repository.dart';
import 'package:handy_man/utils/helpers/common_utils.dart';
import 'package:handy_man/utils/helpers/toast_helper.dart';
import 'package:handy_man/utils/router/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';

class QuotationListNotifier extends BaseChangeNotifier {
  final List<int> _selected = [];
  List<QuotationRequestListData> jobs = [];
  int? jobId;

  bool? consentIsAtHome; // Q1
  bool? consentOkWhenOut; // Q2
  bool consentAcceptedTerms = false;
  bool consentSubmitting = false;

  // Controllers for text fields
  final TextEditingController consentKeyLocationController = TextEditingController();
  final TextEditingController consentAltTimeController = TextEditingController();
  final TextEditingController consentExtraNotesController = TextEditingController();
  final TextEditingController consentVisitDateController = TextEditingController(); // yyyy-MM-dd

  QuotationListNotifier(this.jobId) {
    initializeData();
  }

  initializeData() async {
    await loadUserData();
    await apiQuotationRequestList();
  }

  @override
  void dispose() {
    consentKeyLocationController.dispose();
    consentAltTimeController.dispose();
    consentExtraNotesController.dispose();
    consentVisitDateController.dispose();
    super.dispose();
  }

  void resetConsentForm() {
    consentIsAtHome = null;
    consentOkWhenOut = null;
    consentAcceptedTerms = false;
    consentSubmitting = false;
    consentKeyLocationController.clear();
    consentAltTimeController.clear();
    consentExtraNotesController.clear();
    consentVisitDateController.clear();
    notifyListeners();
  }

  void setIsAtHome(bool? value) {
    consentIsAtHome = value;
    if (value == true) {
      // Clear "not at home" related fields
      consentOkWhenOut = null;
      consentKeyLocationController.clear();
      consentAltTimeController.clear();
    }
    notifyListeners();
  }

  void setOkWhenOut(bool? value) {
    consentOkWhenOut = value;
    notifyListeners();
  }

  void setAcceptedTerms(bool value) {
    consentAcceptedTerms = value;
    notifyListeners();
  }

  void setVisitDate(DateTime date) {
    // format as yyyy-MM-dd
    final String formatted =
        "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
    consentVisitDateController.text = formatted;
    notifyListeners();
  }

  String _buildConsentSummary() {
    final buffer = StringBuffer();

    buffer.writeln("US Home Service – Access Consent:");

    buffer.writeln(
      consentIsAtHome == true
          ? "- Customer will be at home during the scheduled visit."
          : "- Customer will NOT be at home during the scheduled visit.",
    );

    if (consentIsAtHome == false) {
      if (consentOkWhenOut == true) {
        buffer.writeln("- Customer allows vendor to visit when they are not at home.");
        buffer.writeln("- Key / access instructions: ${consentKeyLocationController.text.trim()}");
      } else {
        buffer.writeln("- Customer does not allow vendor to visit when they are out.");
        buffer.writeln("- Customer requested alternative date/time: ${consentAltTimeController.text.trim()}");
      }
    }

    buffer.writeln("- Terms & conditions accepted by customer.");
    return buffer.toString();
  }

  Future<void> submitBookingConsent(
      BuildContext context, {
        required int jobId,
        required int quotationRequestId,
        required int quotationResponseId,
        required int vendorId,
        String? vendorName,
        String? initialNote, // optional if you want to pass something default
      }) async {
    // 1) Basic validations (moved from screen)
    if (consentVisitDateController.text.trim().isEmpty) {
      ToastHelper.showError("Please select the service date.");
      return;
    }

    if (consentIsAtHome == null) {
      ToastHelper.showError("Please confirm if you will be at home at the selected time.");
      return;
    }

    if (consentIsAtHome == false && consentOkWhenOut == null) {
      ToastHelper.showError("Please confirm if it is okay to visit when you are out.");
      return;
    }

    if (consentIsAtHome == false &&
        consentOkWhenOut == true &&
        consentKeyLocationController.text.trim().isEmpty) {
      ToastHelper.showError("Please specify where the key/access instructions will be.");
      return;
    }

    if (consentIsAtHome == false &&
        consentOkWhenOut == false &&
        consentAltTimeController.text.trim().isEmpty) {
      ToastHelper.showError("Please provide an alternative preferred date/time.");
      return;
    }

    if (!consentAcceptedTerms) {
      ToastHelper.showError("Please accept the home access terms and conditions.");
      return;
    }

    consentSubmitting = true;
    notifyListeners();

    final String consentSummary = _buildConsentSummary();

    final String combinedRemarks = [
      if (initialNote != null && initialNote.isNotEmpty) initialNote,
      consentSummary,
      if (consentExtraNotesController.text.trim().isNotEmpty)
        "Customer additional note: ${consentExtraNotesController.text.trim()}",
    ].where((e) => e != null && e.toString().trim().isNotEmpty).join("\n");

    try {
      await apiJobBooking(
        context,
        jobId: jobId,
        quotationRequestId: quotationRequestId,
        quotationResponseId: quotationResponseId,
        vendorId: vendorId,
        remarks: combinedRemarks,
        dateOfVisit: consentVisitDateController.text.trim(),
      );

      // if apiJobBooking navigates on success, just reset local form
      resetConsentForm();
    } finally {
      consentSubmitting = false;
      notifyListeners();
    }
  }

  Future<void> apiQuotationRequestList() async {
    try {
      isLoading = true;
      notifyListeners();

      final parsed = await CustomerDashboardRepository.instance
          .apiQuotationList(jobId?.toString() ?? "0") as QuotationRequestListResponse;

      if (parsed.success == true && parsed.data != null) {
        jobs = parsed.data!;

        print("📦 Jobs Data:");
        for (var job in jobs) {
          print("🛠 Job ID: ${job.jobId}");
          print("📑 Quotations count: ${job.jobQuotationRequest?.length ?? 0}");

          final quotations = job.jobQuotationRequest ?? [];
          for (var q in quotations) {
            print("➡️ Quotation ID: ${q.quotationId}, Vendor ID: ${q.toVendorId}, Has Response: ${q.hasQuotationResponse}");
          }
        }
      }
    } catch (e, stackTrace) {
      print("❌ Error fetching quotation requests: $e");
      print("Stack: $stackTrace");
      ToastHelper.showError('An error occurred. Please try again.');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> apiJobBooking(
      BuildContext context, {
        required int jobId,
        required int quotationRequestId,
        required int quotationResponseId,
        required int vendorId,
        String? remarks,
        required String dateOfVisit, // yyyy-MM-dd
      }) async {
    try {
      final request = CreateJobBookingRequest(
        jobId: jobId,
        quotationRequestId: quotationRequestId,
        quotationResponseId: quotationResponseId,
        vendorId: vendorId,
        remarks: remarks ?? "Accepted by customer",
        createdBy: userData?.name ?? "Customer",
        dateOfVisit: dateOfVisit,

        // ⚠️ If your DB requires VisitorEmail (as the error showed), include it here:
        // visitorEmail: userData?.email,  // <- add this field in the request model if present
      );

      final result = await CustomerDashboardRepository.instance.apiCreateJobBookingRequest(request);
      print("result");
      print(result);

      await _handleCreatedJobSuccess(result, jobId, context);
    } catch (e) {
      print("result error");
      print(e);
      ToastHelper.showError('An error occurred. Please try again.');
      notifyListeners();
    }
  }

  Future<void> _handleCreatedJobSuccess(Object? result, int? jobId, BuildContext context) async {
    // Case 1: Booking returned email preview (like site-visit)
    if (result is JobBookingResponse && result.emailPreview != null) {
      final emailData = result.emailPreview!;
      final email = Email(
        body: emailData.body ?? "",
        subject: emailData.subject ?? "Job Booking Confirmation",
        recipients: emailData.to ?? const [],
        cc: emailData.cc ?? const [],
        isHTML: true,
      );

      try {
        await FlutterEmailSender.send(email);
        ToastHelper.showSuccess(result.message ?? "Booking created and email prepared.");
      } catch (e) {
        print("Error launching email client: $e");
        ToastHelper.showError("No email client available on this device.");
      }

      // Update status if you have a status for booking confirmation
      await apiUpdateJobStatus(AppStatus.quotationAccepted.id);

      // Navigate to success screen
      Navigator.pushNamed(context, AppRoutes.bookingConfirmation, arguments: jobId?.toString());
      return;
    }

    // Case 2: Generic common response
    if (result is CommonResponse) {
      if (result.success == true) {
        ToastHelper.showSuccess(result.message ?? "Booking created successfully.");
        await apiUpdateJobStatus(AppStatus.quotationAccepted.id);
        Navigator.pushNamed(context, AppRoutes.bookingConfirmation, arguments: jobId?.toString());
      } else {
        ToastHelper.showError(result.message ?? "Failed to create booking.");
      }
      return;
    }

    // Fallback
    ToastHelper.showError("Unexpected response from server.");
  }


  Future<void> apiUpdateJobStatus(int? statusId, {bool? isReject = false}) async {
    if (statusId == null) return;
    try {
      notifyListeners();

      final parsed = await CommonRepository.instance.apiUpdateJobStatus(
        UpdateJobStatusRequest(jobId: jobId, statusId: statusId, createdBy: userData?.name ?? "", vendorId: userData?.customerId ?? 0),
      );

      if(isReject ?? false) ToastHelper.showSuccess("Quotation Rejected successfully!");

    } catch (e, stackTrace) {
      print("❌ Error updating job status: $e");
      print("Stack: $stackTrace");
      // ToastHelper.showError('An error occurred. Please try again.');
    } finally {
      notifyListeners();
    }
  }

  bool isSelected(int index) => _selected.contains(index);

  void toggle(int index) {
    if (_selected.contains(index)) {
      _selected.remove(index);
    } else {
      _selected.add(index);
    }
    notifyListeners();
  }

  Future<void> acceptSiteVisit(BuildContext context, int siteVisitId, {String? vendorEmail}) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await CustomerJobsRepository.instance
          .apiSiteVisitCustomerResponse(
        CustomerResponseRequest(siteVisitId: siteVisitId, isAccepted: true, jobid: jobId),
      );

      if (response is CustomerResponse && response.emailPreview != null) {
        final emailData = response.emailPreview!;

        // Update job status
        await apiUpdateJobStatus(AppStatus.siteVisitAccepted.id);

        // Prepare dynamic email
        final email = Email(
          body: emailData.body ?? "",
          subject: emailData.subject ?? "Site Visit Accepted",
          recipients: emailData.to ?? [],
          cc: emailData.cc ?? [],
          isHTML: true,
        );

        try {
          await FlutterEmailSender.send(email);
          ToastHelper.showSuccess("Site visit accepted successfully");
        } catch (e) {
          print("Error launching email client: $e");
          ToastHelper.showError("No email client available on this device.");
        }

        // Pop the screen back
        Navigator.pop(context);
      } else {
        ToastHelper.showError("Failed to accept site visit.");
      }
    } catch (e, st) {
      print("Error accepting site visit: $e");
      print(st);
      ToastHelper.showError('An error occurred. Please try again.');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Reject Site Visit
  Future<void> rejectSiteVisit(BuildContext context, int siteVisitId) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await CustomerJobsRepository.instance
          .apiSiteVisitCustomerResponse(
          CustomerResponseRequest(siteVisitId: siteVisitId, isAccepted: false, jobid: jobId));

      if (response is CustomerResponseRejectResponse) {
        ToastHelper.showSuccess("Site visit rejected successfully");
        await apiUpdateJobStatus(AppStatus.siteVisitRejected.id);

        // Pop the screen back
        Navigator.pop(context);
      } else {
        ToastHelper.showError("Failed to reject site visit.");
      }
    } catch (e) {
      print("Error rejecting site visit: $e");
      ToastHelper.showError('An error occurred. Please try again.');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  List<int> get selectedIndexes => _selected;
}
