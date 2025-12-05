// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(days) => "${days} days ago";

  static String m1(email) => "Please confirm by typing ${email} below.";

  static String m2(date) => "Estimated service time by ${date}";

  static String m3(id) => "#{${id}}";

  static String m4(section) =>
      "You can monitor the progress anytime from the ${section} section.";

  static String m5(jobId) => "#${jobId}";

  static String m6(count) => "(x${count})";

  static String m7(amount) => "PAY ${amount}";

  static String m8(min, max) => "Price Range: AED ${min} - AED ${max}";

  static String m9(id) => "Quotation ID: ${id}";

  static String m10(count) => "${count} ratings and reviews";

  static String m11(date) => "Requested date: ${date}";

  static String m12(seconds) => "Resend available in ${seconds}s";

  static String m13(count) => "${count} reviews";

  static String m14(count) => "(${count})";

  static String m15(count) => "${count} vendors selected";

  static String m16(name) => "Call - ${name}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "about": MessageLookupByLibrary.simpleMessage("About"),
        "addFeedback": MessageLookupByLibrary.simpleMessage("Add Feedback"),
        "addMediaOptional":
            MessageLookupByLibrary.simpleMessage("Add photo/video (optional)"),
        "applyFilter": MessageLookupByLibrary.simpleMessage("Apply Filter"),
        "backToDashboard":
            MessageLookupByLibrary.simpleMessage("Back to Dashboard"),
        "backToServices":
            MessageLookupByLibrary.simpleMessage("Back to Services"),
        "beforeAfterImages":
            MessageLookupByLibrary.simpleMessage("Before & After Images"),
        "billing": MessageLookupByLibrary.simpleMessage("Billing"),
        "blockColon": MessageLookupByLibrary.simpleMessage("Block:"),
        "bookingIdColon": MessageLookupByLibrary.simpleMessage("Booking ID:"),
        "bookings": MessageLookupByLibrary.simpleMessage("Bookings"),
        "buildingColon": MessageLookupByLibrary.simpleMessage("Building:"),
        "categories": MessageLookupByLibrary.simpleMessage("Categories"),
        "category": MessageLookupByLibrary.simpleMessage("Category"),
        "changeLanguage":
            MessageLookupByLibrary.simpleMessage("Change Language"),
        "changeLanguageTo":
            MessageLookupByLibrary.simpleMessage("Switch Language -"),
        "changeOrCancelGoToHistory": MessageLookupByLibrary.simpleMessage(
            "To change or cancel booking go to Booking History"),
        "changePassword":
            MessageLookupByLibrary.simpleMessage("Change Password"),
        "changePasswordDescription": MessageLookupByLibrary.simpleMessage(
            "For better security, use a mix of upper/lowercase letters, numbers, and special characters in your new password."),
        "clear": MessageLookupByLibrary.simpleMessage("Clear"),
        "collectingBestQuotations": MessageLookupByLibrary.simpleMessage(
            "We are now collecting the best quotations for your request. This may take a short while."),
        "common_add": MessageLookupByLibrary.simpleMessage("Add"),
        "common_address": MessageLookupByLibrary.simpleMessage("Address"),
        "common_after": MessageLookupByLibrary.simpleMessage("After"),
        "common_back": MessageLookupByLibrary.simpleMessage("Back"),
        "common_before": MessageLookupByLibrary.simpleMessage("Before"),
        "common_block": MessageLookupByLibrary.simpleMessage("Block"),
        "common_building": MessageLookupByLibrary.simpleMessage("Building"),
        "common_call": MessageLookupByLibrary.simpleMessage("Call"),
        "common_cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "common_category": MessageLookupByLibrary.simpleMessage("Category"),
        "common_completed": MessageLookupByLibrary.simpleMessage("Completed"),
        "common_customer_name":
            MessageLookupByLibrary.simpleMessage("Customer Name"),
        "common_dash": MessageLookupByLibrary.simpleMessage("-"),
        "common_dashboard": MessageLookupByLibrary.simpleMessage("Dashboard"),
        "common_email": MessageLookupByLibrary.simpleMessage("Email"),
        "common_full_name": MessageLookupByLibrary.simpleMessage("Full Name"),
        "common_hash_prefix": MessageLookupByLibrary.simpleMessage("#"),
        "common_job_description":
            MessageLookupByLibrary.simpleMessage("Job Description:"),
        "common_logout": MessageLookupByLibrary.simpleMessage("Logout"),
        "common_mobile_number":
            MessageLookupByLibrary.simpleMessage("Mobile Number"),
        "common_na": MessageLookupByLibrary.simpleMessage("N/A"),
        "common_next": MessageLookupByLibrary.simpleMessage("Next"),
        "common_no_file_selected":
            MessageLookupByLibrary.simpleMessage("No file selected"),
        "common_none": MessageLookupByLibrary.simpleMessage("None"),
        "common_not_added": MessageLookupByLibrary.simpleMessage("Not Added"),
        "common_notes": MessageLookupByLibrary.simpleMessage("Notes"),
        "common_password": MessageLookupByLibrary.simpleMessage("Password"),
        "common_phone": MessageLookupByLibrary.simpleMessage("Phone"),
        "common_priority": MessageLookupByLibrary.simpleMessage("Priority"),
        "common_requested": MessageLookupByLibrary.simpleMessage("Requested"),
        "common_requested_date":
            MessageLookupByLibrary.simpleMessage("Requested Date:"),
        "common_save": MessageLookupByLibrary.simpleMessage("Save"),
        "common_service_name":
            MessageLookupByLibrary.simpleMessage("Service Name"),
        "common_sign_in": MessageLookupByLibrary.simpleMessage("Sign in"),
        "common_sign_up": MessageLookupByLibrary.simpleMessage("Sign up"),
        "common_status": MessageLookupByLibrary.simpleMessage("Status"),
        "common_upload": MessageLookupByLibrary.simpleMessage("Upload"),
        "common_user_id": MessageLookupByLibrary.simpleMessage("User ID"),
        "common_view_details":
            MessageLookupByLibrary.simpleMessage("View Details"),
        "communityColon": MessageLookupByLibrary.simpleMessage("Community:"),
        "compare": MessageLookupByLibrary.simpleMessage("Compare"),
        "compareImages": MessageLookupByLibrary.simpleMessage("Compare Images"),
        "confirmPassword":
            MessageLookupByLibrary.simpleMessage("Confirm Password"),
        "connectingResidents": MessageLookupByLibrary.simpleMessage(
            "Connecting residents, services, and support—seamlessly in one app."),
        "connecting_residents_alt":
            MessageLookupByLibrary.simpleMessage("Connecting residents…"),
        "contactColon": MessageLookupByLibrary.simpleMessage("Contact:"),
        "currency_aed": MessageLookupByLibrary.simpleMessage("AED"),
        "currentPassword":
            MessageLookupByLibrary.simpleMessage("Current Password"),
        "customLocation":
            MessageLookupByLibrary.simpleMessage("Custom Location"),
        "dashboardSection": MessageLookupByLibrary.simpleMessage("Dashboard"),
        "dashboard_completed":
            MessageLookupByLibrary.simpleMessage("Completed"),
        "dashboard_ongoing": MessageLookupByLibrary.simpleMessage("Ongoing"),
        "daysAgo": m0,
        "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete Account"),
        "deleteAccountConfirmText": m1,
        "deleteAccountIrreversible": MessageLookupByLibrary.simpleMessage(
            "This action is irreversible and will remove your profile, history, and preferences permanently."),
        "deleteAccountWarning": MessageLookupByLibrary.simpleMessage(
            "You\'re about to delete your account and all associated data."),
        "description": MessageLookupByLibrary.simpleMessage("Description"),
        "dontHaveAccount":
            MessageLookupByLibrary.simpleMessage("Don\'t have an account?"),
        "downloadInvoice":
            MessageLookupByLibrary.simpleMessage("Download Invoice"),
        "editProfile": MessageLookupByLibrary.simpleMessage("Edit Profile"),
        "editServices": MessageLookupByLibrary.simpleMessage("Edit Services"),
        "emailAddress": MessageLookupByLibrary.simpleMessage("Email Address"),
        "emailOrPhone":
            MessageLookupByLibrary.simpleMessage("Email or Phone number"),
        "emailRequired":
            MessageLookupByLibrary.simpleMessage("Email is required"),
        "employeeNameColon":
            MessageLookupByLibrary.simpleMessage("Employee Name:"),
        "employeeVerificationInProgress": MessageLookupByLibrary.simpleMessage(
            "The employee verification process is in progress. Once verification is complete, the employee will visit your site to carry out the inspection and provide you with the accurate quotation."),
        "enquireNow": MessageLookupByLibrary.simpleMessage("Enquire Now"),
        "estimatedArrivalLabel":
            MessageLookupByLibrary.simpleMessage("Estimated Arrival:"),
        "estimatedServiceTimeBy": m2,
        "favorites": MessageLookupByLibrary.simpleMessage("Favorites"),
        "feedback": MessageLookupByLibrary.simpleMessage("Feedback"),
        "feedbackPrompt": MessageLookupByLibrary.simpleMessage(
            "We value your feedback—please share your experience to help us improve in the future."),
        "filterServices":
            MessageLookupByLibrary.simpleMessage("Filter Services"),
        "forgetPassword":
            MessageLookupByLibrary.simpleMessage("Forget password?"),
        "grand_total_label":
            MessageLookupByLibrary.simpleMessage("Grand Total"),
        "history_card_book_again":
            MessageLookupByLibrary.simpleMessage("Book Again"),
        "history_card_view_details":
            MessageLookupByLibrary.simpleMessage("View Details"),
        "holdNote": MessageLookupByLibrary.simpleMessage(
            "Note: The job is on hold due to a pending issue."),
        "home": MessageLookupByLibrary.simpleMessage("Home"),
        "incorrectEmailFormat":
            MessageLookupByLibrary.simpleMessage("Incorrect Email Format"),
        "initiatePayment":
            MessageLookupByLibrary.simpleMessage("Initiate Payment"),
        "invalidEmail":
            MessageLookupByLibrary.simpleMessage("Invalid email address"),
        "invalidMobile":
            MessageLookupByLibrary.simpleMessage("Invalid mobile number"),
        "jobDescriptionHint":
            MessageLookupByLibrary.simpleMessage("Short description…"),
        "jobIdFormat": m3,
        "jobRequestList":
            MessageLookupByLibrary.simpleMessage("Job Request List"),
        "jobRequestSubmittedToVendors": MessageLookupByLibrary.simpleMessage(
            "Your job request has been submitted to the selected vendors."),
        "latShort": MessageLookupByLibrary.simpleMessage("Lat"),
        "lngShort": MessageLookupByLibrary.simpleMessage("Lng"),
        "login": MessageLookupByLibrary.simpleMessage("Login"),
        "loginSuccess": MessageLookupByLibrary.simpleMessage("Login success!"),
        "makePayment": MessageLookupByLibrary.simpleMessage("Make Payment"),
        "messages": MessageLookupByLibrary.simpleMessage("Messages"),
        "mobileHintUAE": MessageLookupByLibrary.simpleMessage("5x xxx xxxx"),
        "mobileRequired":
            MessageLookupByLibrary.simpleMessage("Mobile number is required"),
        "monitorProgressFromSection": m4,
        "nav_explore": MessageLookupByLibrary.simpleMessage("Explore"),
        "nav_jobs": MessageLookupByLibrary.simpleMessage("Jobs"),
        "nav_quotation": MessageLookupByLibrary.simpleMessage("Quotation"),
        "near10km": MessageLookupByLibrary.simpleMessage("Near 10km"),
        "near1km": MessageLookupByLibrary.simpleMessage("Near 1km"),
        "near5km": MessageLookupByLibrary.simpleMessage("Near 5km"),
        "networkErrorTitle":
            MessageLookupByLibrary.simpleMessage("Network Error"),
        "newPassword": MessageLookupByLibrary.simpleMessage("New Password"),
        "newService": MessageLookupByLibrary.simpleMessage("New Service"),
        "noImagePairsAvailable":
            MessageLookupByLibrary.simpleMessage("No image pairs available"),
        "noInternetMessage": MessageLookupByLibrary.simpleMessage(
            "No internet connection.\nPlease check your connection and try again."),
        "noJobsFound": MessageLookupByLibrary.simpleMessage("No jobs found"),
        "noOngoingJobs":
            MessageLookupByLibrary.simpleMessage("No ongoing jobs."),
        "noPreviousJobs":
            MessageLookupByLibrary.simpleMessage("No previous jobs"),
        "noQuotationsFound":
            MessageLookupByLibrary.simpleMessage("No quotations found"),
        "noRequestsFound":
            MessageLookupByLibrary.simpleMessage("No requests found"),
        "notes_title": MessageLookupByLibrary.simpleMessage("Notes:"),
        "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
        "otpSentMessage": MessageLookupByLibrary.simpleMessage(
            "We’ve sent a 6-digit code to your registered email ID."),
        "owner": MessageLookupByLibrary.simpleMessage("Owner"),
        "pageNotFound": MessageLookupByLibrary.simpleMessage("Page Not Found"),
        "pageNotFoundDescription": MessageLookupByLibrary.simpleMessage(
            "404 - The page you are looking for does not exist."),
        "passwordRequired":
            MessageLookupByLibrary.simpleMessage("Password is required"),
        "passwordTooShort": MessageLookupByLibrary.simpleMessage(
            "Password must be at least 6 characters"),
        "paymentMethodColon":
            MessageLookupByLibrary.simpleMessage("Payment Method:"),
        "paymentSuccessful":
            MessageLookupByLibrary.simpleMessage("Payment Successful"),
        "payment_apply": MessageLookupByLibrary.simpleMessage("Apply"),
        "payment_card_details":
            MessageLookupByLibrary.simpleMessage("Card Details"),
        "payment_card_number":
            MessageLookupByLibrary.simpleMessage("Card Number"),
        "payment_cardholder_name":
            MessageLookupByLibrary.simpleMessage("Cardholder Name"),
        "payment_contact_info":
            MessageLookupByLibrary.simpleMessage("Contact Info"),
        "payment_cvv": MessageLookupByLibrary.simpleMessage("CVV"),
        "payment_email_address":
            MessageLookupByLibrary.simpleMessage("Email Address"),
        "payment_expiry_date":
            MessageLookupByLibrary.simpleMessage("Expiry Date"),
        "payment_job_id_format": m5,
        "payment_line_qty_suffix": m6,
        "payment_method":
            MessageLookupByLibrary.simpleMessage("Payment Method"),
        "payment_pay_cta": m7,
        "payment_phone_number":
            MessageLookupByLibrary.simpleMessage("Phone Number"),
        "payment_price_breakdown":
            MessageLookupByLibrary.simpleMessage("Price Breakdown"),
        "payment_promo_code":
            MessageLookupByLibrary.simpleMessage("Promo Code"),
        "payment_service_details":
            MessageLookupByLibrary.simpleMessage("Service Details"),
        "payment_show_less": MessageLookupByLibrary.simpleMessage("Show less"),
        "payment_show_more": MessageLookupByLibrary.simpleMessage("Show more"),
        "payment_subtotal": MessageLookupByLibrary.simpleMessage("Subtotal"),
        "payment_terms_1": MessageLookupByLibrary.simpleMessage(
            "By proceeding, you authorize us to charge the displayed amount to your selected payment method."),
        "payment_terms_2": MessageLookupByLibrary.simpleMessage(
            "All payments are final and non-refundable unless required by applicable law."),
        "payment_terms_3": MessageLookupByLibrary.simpleMessage(
            "Service fulfillment is subject to availability and scheduling constraints."),
        "payment_terms_4": MessageLookupByLibrary.simpleMessage(
            "We are not responsible for delays or interruptions caused by factors beyond our control (e.g., technical issues, third-party providers)."),
        "payment_terms_5": MessageLookupByLibrary.simpleMessage(
            "Your contact details may be used solely for transactional communication and service updates."),
        "payment_terms_6": MessageLookupByLibrary.simpleMessage(
            "By completing this payment, you acknowledge that you have read and agreed to these Terms & Conditions."),
        "payment_total": MessageLookupByLibrary.simpleMessage("TOTAL"),
        "payment_vat": MessageLookupByLibrary.simpleMessage("VAT"),
        "pendingQuotation":
            MessageLookupByLibrary.simpleMessage("Pending Quotation"),
        "pleaseChooseYourRole": MessageLookupByLibrary.simpleMessage(
            "Please choose your role to proceed"),
        "pleaseEnterVerificationCode": MessageLookupByLibrary.simpleMessage(
            "Please enter your verification code"),
        "preferredDateTime":
            MessageLookupByLibrary.simpleMessage("Preferred Date & Time"),
        "priceRangeWithAed": m8,
        "price_grand_total":
            MessageLookupByLibrary.simpleMessage("Grand Total"),
        "price_subtotal": MessageLookupByLibrary.simpleMessage("Subtotal"),
        "price_vat_with_rate": MessageLookupByLibrary.simpleMessage("VAT (5%)"),
        "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
        "profile": MessageLookupByLibrary.simpleMessage("Profile"),
        "quotationDeclined":
            MessageLookupByLibrary.simpleMessage("Quotation declined"),
        "quotationId": m9,
        "quotationItems":
            MessageLookupByLibrary.simpleMessage("Quotation items"),
        "quotationList": MessageLookupByLibrary.simpleMessage("Quotation List"),
        "quotationNotProvidedYet":
            MessageLookupByLibrary.simpleMessage("Quotation not provided yet"),
        "quotation_add_material_row":
            MessageLookupByLibrary.simpleMessage("Add Material Row"),
        "quotation_add_service_row":
            MessageLookupByLibrary.simpleMessage("Add Service Row"),
        "quotation_breakdown_title":
            MessageLookupByLibrary.simpleMessage("Quotation Breakdown"),
        "quotation_card_amount_label":
            MessageLookupByLibrary.simpleMessage("AED"),
        "quotation_card_status_approved":
            MessageLookupByLibrary.simpleMessage("Approved"),
        "quotation_card_status_pending":
            MessageLookupByLibrary.simpleMessage("Pending"),
        "quotation_card_status_rejected":
            MessageLookupByLibrary.simpleMessage("Rejected"),
        "quotation_details_title":
            MessageLookupByLibrary.simpleMessage("Quotation Details"),
        "quotation_material_title":
            MessageLookupByLibrary.simpleMessage("Material Details"),
        "quotation_notes_hint": MessageLookupByLibrary.simpleMessage(
            "Add any additional notes here"),
        "quotation_notes_label": MessageLookupByLibrary.simpleMessage("Notes"),
        "quotation_service_title":
            MessageLookupByLibrary.simpleMessage("Service Details"),
        "quotation_table_charges":
            MessageLookupByLibrary.simpleMessage("Charges"),
        "quotation_table_description":
            MessageLookupByLibrary.simpleMessage("Description"),
        "quotation_table_qty": MessageLookupByLibrary.simpleMessage("Qty"),
        "quotation_table_total": MessageLookupByLibrary.simpleMessage("Total"),
        "quotation_table_unit_price":
            MessageLookupByLibrary.simpleMessage("Unit Price"),
        "ratingExcellent": MessageLookupByLibrary.simpleMessage("Excellent"),
        "ratingGood": MessageLookupByLibrary.simpleMessage("Good"),
        "ratingNeutral": MessageLookupByLibrary.simpleMessage("Neutral"),
        "ratingPoor": MessageLookupByLibrary.simpleMessage("Poor"),
        "ratingVeryBad": MessageLookupByLibrary.simpleMessage("Very Bad"),
        "ratingsAndReviews":
            MessageLookupByLibrary.simpleMessage("Ratings & Reviews"),
        "ratingsAndReviewsCount": m10,
        "rebookService": MessageLookupByLibrary.simpleMessage("Rebook Service"),
        "registration_address_title":
            MessageLookupByLibrary.simpleMessage("Address Details"),
        "registration_create_account_subtitle":
            MessageLookupByLibrary.simpleMessage(
                "One account, endless possibilities."),
        "registration_create_account_title":
            MessageLookupByLibrary.simpleMessage("Create Your Account"),
        "registration_hint_community":
            MessageLookupByLibrary.simpleMessage("Enter Community"),
        "registration_privacy_text": MessageLookupByLibrary.simpleMessage(
            "By creating this accounts means you agree to the Terms and Conditions, and our Privacy Policy"),
        "remarksColon": MessageLookupByLibrary.simpleMessage("Remarks:"),
        "rememberMe": MessageLookupByLibrary.simpleMessage("Remember me"),
        "requestIdColon": MessageLookupByLibrary.simpleMessage("Request ID:"),
        "requestSentSuccessfully":
            MessageLookupByLibrary.simpleMessage("Request sent successfully"),
        "requestedDate": m11,
        "requiredField":
            MessageLookupByLibrary.simpleMessage("This field is required"),
        "resendAvailableIn": m12,
        "resendCode": MessageLookupByLibrary.simpleMessage("Resend Code"),
        "resetPassword": MessageLookupByLibrary.simpleMessage("Reset Password"),
        "resetPasswordDescription": MessageLookupByLibrary.simpleMessage(
            "Enter and confirm your new password to complete the reset process."),
        "retry": MessageLookupByLibrary.simpleMessage("Retry"),
        "reviewsCount": m13,
        "reviewsCountParen": m14,
        "rework": MessageLookupByLibrary.simpleMessage("Rework"),
        "savePassword": MessageLookupByLibrary.simpleMessage("Save Password"),
        "search": MessageLookupByLibrary.simpleMessage("Search"),
        "searchYourAddress":
            MessageLookupByLibrary.simpleMessage("Search your address"),
        "select": MessageLookupByLibrary.simpleMessage("Select"),
        "selectCategory":
            MessageLookupByLibrary.simpleMessage("Select Category"),
        "selectLocation":
            MessageLookupByLibrary.simpleMessage("Select Location"),
        "selectServiceType":
            MessageLookupByLibrary.simpleMessage("Select Service Type"),
        "selectSpecificService":
            MessageLookupByLibrary.simpleMessage("Select Specific Service"),
        "selectThisLocation":
            MessageLookupByLibrary.simpleMessage("Select This Location"),
        "sent_quotations_empty":
            MessageLookupByLibrary.simpleMessage("No quotations sent."),
        "services": MessageLookupByLibrary.simpleMessage("Services"),
        "settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "showLess": MessageLookupByLibrary.simpleMessage("Show Less"),
        "showMore": MessageLookupByLibrary.simpleMessage("Show More"),
        "signInWithUaePass":
            MessageLookupByLibrary.simpleMessage("Sign in with UAE PASS"),
        "siteVisitRequestedByVendor": MessageLookupByLibrary.simpleMessage(
            "Site Visit Requested by Vendor"),
        "siteVisitRequired":
            MessageLookupByLibrary.simpleMessage("Site Visit Required"),
        "siteVisitStatus":
            MessageLookupByLibrary.simpleMessage("Site Visit Status"),
        "site_visit_add_employee":
            MessageLookupByLibrary.simpleMessage("Add Employee"),
        "site_visit_assign_employee":
            MessageLookupByLibrary.simpleMessage("Assign Employee"),
        "site_visit_assigned_employees":
            MessageLookupByLibrary.simpleMessage("Assigned Employees"),
        "site_visit_back_home":
            MessageLookupByLibrary.simpleMessage("Back to Home"),
        "site_visit_badge_accepted":
            MessageLookupByLibrary.simpleMessage("Site Visit Accepted"),
        "site_visit_badge_rejected":
            MessageLookupByLibrary.simpleMessage("Site Visit Rejected"),
        "site_visit_badge_requested":
            MessageLookupByLibrary.simpleMessage("Site Visit Requested"),
        "site_visit_decline": MessageLookupByLibrary.simpleMessage("Decline"),
        "site_visit_empty":
            MessageLookupByLibrary.simpleMessage("No site visit requests"),
        "site_visit_no_employees":
            MessageLookupByLibrary.simpleMessage("No employees added yet."),
        "site_visit_quotation_submitted": MessageLookupByLibrary.simpleMessage(
            "Quotation has been submitted."),
        "site_visit_submit_employees":
            MessageLookupByLibrary.simpleMessage("Submit Employees"),
        "site_visit_update_quotation":
            MessageLookupByLibrary.simpleMessage("Update Quotation"),
        "sortBy": MessageLookupByLibrary.simpleMessage("Sort By"),
        "stepCategory": MessageLookupByLibrary.simpleMessage("Category"),
        "stepDetails": MessageLookupByLibrary.simpleMessage("Details"),
        "stepServiceType": MessageLookupByLibrary.simpleMessage("Service Type"),
        "submit": MessageLookupByLibrary.simpleMessage("Submit"),
        "submit_quotation_button":
            MessageLookupByLibrary.simpleMessage("Submit Quotation"),
        "subtotal_label": MessageLookupByLibrary.simpleMessage("Subtotal"),
        "switchLng": MessageLookupByLibrary.simpleMessage("Español"),
        "tenant": MessageLookupByLibrary.simpleMessage("Tenant"),
        "thankYouForBooking":
            MessageLookupByLibrary.simpleMessage("Thank you for booking!"),
        "thankYouForUsingService": MessageLookupByLibrary.simpleMessage(
            "Thank you for using our service!"),
        "top_vendors_default_address":
            MessageLookupByLibrary.simpleMessage("Address"),
        "top_vendors_default_vendor_name":
            MessageLookupByLibrary.simpleMessage("Vendor Name"),
        "top_vendors_distance_unavailable":
            MessageLookupByLibrary.simpleMessage("Distance unavailable"),
        "top_vendors_no_data": MessageLookupByLibrary.simpleMessage(
            "No vendors found for this service"),
        "top_vendors_proceed": MessageLookupByLibrary.simpleMessage("Proceed"),
        "top_vendors_selected_count": m15,
        "top_vendors_subheading": MessageLookupByLibrary.simpleMessage(
            "Select Vendors to provide the best quotation for the Service"),
        "top_vendors_title":
            MessageLookupByLibrary.simpleMessage("Top Vendors"),
        "totalAmountColon":
            MessageLookupByLibrary.simpleMessage("Total Amount:"),
        "totalInclVat":
            MessageLookupByLibrary.simpleMessage("Total (Incl. VAT)"),
        "trackRequest": MessageLookupByLibrary.simpleMessage("Track Request"),
        "tracking_close_map": MessageLookupByLibrary.simpleMessage("Close map"),
        "tracking_est_distance":
            MessageLookupByLibrary.simpleMessage("Est. Distance:"),
        "tracking_est_duration":
            MessageLookupByLibrary.simpleMessage("Est. Duration:"),
        "tracking_footer_call_with_name": m16,
        "tracking_footer_cancel":
            MessageLookupByLibrary.simpleMessage("Cancel Job"),
        "tracking_loading": MessageLookupByLibrary.simpleMessage("Loading..."),
        "unknownPlace": MessageLookupByLibrary.simpleMessage("Unknown place"),
        "vat5": MessageLookupByLibrary.simpleMessage("VAT 5%"),
        "vat_label": MessageLookupByLibrary.simpleMessage("VAT (5%)"),
        "vendor": MessageLookupByLibrary.simpleMessage("Vendor"),
        "vendorCannotEvaluateRemotely": MessageLookupByLibrary.simpleMessage(
            "The vendor cannot evaluate the issue remotely. For an accurate quotation, a site visit and inspection are required."),
        "vendorRejectedYourRequest": MessageLookupByLibrary.simpleMessage(
            "Vendor rejected your request"),
        "vendor_appbar_title":
            MessageLookupByLibrary.simpleMessage("Dashboard"),
        "vendor_bank_account_number":
            MessageLookupByLibrary.simpleMessage("Account Number"),
        "vendor_bank_already_account":
            MessageLookupByLibrary.simpleMessage("Already have an account? "),
        "vendor_bank_branch": MessageLookupByLibrary.simpleMessage("Branch"),
        "vendor_bank_cta_signup":
            MessageLookupByLibrary.simpleMessage("Sign up"),
        "vendor_bank_iban": MessageLookupByLibrary.simpleMessage("iBan Number"),
        "vendor_bank_name": MessageLookupByLibrary.simpleMessage("Bank Name"),
        "vendor_bank_privacy_consent": MessageLookupByLibrary.simpleMessage(
            "By creating this accounts means you agree to the Terms and Conditions, and our Privacy Policy"),
        "vendor_bank_sign_in": MessageLookupByLibrary.simpleMessage("Sign in"),
        "vendor_bank_swift_bic":
            MessageLookupByLibrary.simpleMessage("Swift / BIC Number"),
        "vendor_bank_title":
            MessageLookupByLibrary.simpleMessage("Bank Details"),
        "vendor_dashboard_action_assign_employee":
            MessageLookupByLibrary.simpleMessage("Assign Employee"),
        "vendor_dashboard_action_manage_quotation":
            MessageLookupByLibrary.simpleMessage("Manage Quotation"),
        "vendor_dashboard_action_service_history":
            MessageLookupByLibrary.simpleMessage("Service History"),
        "vendor_dashboard_action_view_new_request":
            MessageLookupByLibrary.simpleMessage("View New Request"),
        "vendor_dashboard_expiry_date":
            MessageLookupByLibrary.simpleMessage("Expiry Date"),
        "vendor_dashboard_license_id":
            MessageLookupByLibrary.simpleMessage("License ID"),
        "vendor_dashboard_pie_accepted":
            MessageLookupByLibrary.simpleMessage("Accepted"),
        "vendor_dashboard_pie_label_jobs":
            MessageLookupByLibrary.simpleMessage("Jobs"),
        "vendor_dashboard_pie_rejected":
            MessageLookupByLibrary.simpleMessage("Rejected"),
        "vendor_dashboard_quick_actions":
            MessageLookupByLibrary.simpleMessage("Quick Actions"),
        "vendor_dashboard_quick_stats":
            MessageLookupByLibrary.simpleMessage("Quick Stats"),
        "vendor_dashboard_status":
            MessageLookupByLibrary.simpleMessage("Status"),
        "vendor_dashboard_status_active":
            MessageLookupByLibrary.simpleMessage("Active"),
        "vendor_dashboard_status_inactive":
            MessageLookupByLibrary.simpleMessage("Inactive"),
        "vendor_dashboard_trade_license_status":
            MessageLookupByLibrary.simpleMessage("Trade License Status"),
        "vendor_drawer_title": MessageLookupByLibrary.simpleMessage("Menu"),
        "vendor_job_history_detail_before_after":
            MessageLookupByLibrary.simpleMessage("Before & After Photos"),
        "vendor_job_history_detail_title":
            MessageLookupByLibrary.simpleMessage("Job History Detail"),
        "vendor_job_history_detail_total_amount":
            MessageLookupByLibrary.simpleMessage("Total Amount"),
        "vendor_job_history_empty":
            MessageLookupByLibrary.simpleMessage("No job history."),
        "vendor_onboard_back": MessageLookupByLibrary.simpleMessage("Back"),
        "vendor_onboard_description_label":
            MessageLookupByLibrary.simpleMessage("Description"),
        "vendor_onboard_logo_title":
            MessageLookupByLibrary.simpleMessage("Upload the Company Logo"),
        "vendor_onboard_submit": MessageLookupByLibrary.simpleMessage("Submit"),
        "vendor_onboard_title":
            MessageLookupByLibrary.simpleMessage("Welcome Aboard!"),
        "vendor_onboard_upload_image_placeholder":
            MessageLookupByLibrary.simpleMessage(
                "Upload Image\\nRecommended: 500x500px, PNG/JPG"),
        "vendor_trade_license_expiry_label":
            MessageLookupByLibrary.simpleMessage("Trade License Expiry Date"),
        "vendor_trade_license_number_label":
            MessageLookupByLibrary.simpleMessage("Trade License number"),
        "vendor_trading_title":
            MessageLookupByLibrary.simpleMessage("Trading Details"),
        "vendorsWillNotify": MessageLookupByLibrary.simpleMessage(
            "You will be notified as soon as vendors respond."),
        "verify": MessageLookupByLibrary.simpleMessage("Verify"),
        "verifyProgress":
            MessageLookupByLibrary.simpleMessage("Verify Progress"),
        "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
        "waitingForVendorResponseRejectedSiteVisit":
            MessageLookupByLibrary.simpleMessage(
                "Waiting for vendor response. You have rejected the site visit request."),
        "welcome": MessageLookupByLibrary.simpleMessage("Welcome to the App"),
        "welcomeToCommunityApp": MessageLookupByLibrary.simpleMessage(
            "Welcome to HandyMan solutions"),
        "welcome_to_community_app":
            MessageLookupByLibrary.simpleMessage("Welcome to Community App"),
        "workDetails": MessageLookupByLibrary.simpleMessage("Work Details"),
        "youWillReceiveEmailAt": MessageLookupByLibrary.simpleMessage(
            "You will receive an email at"),
        "yourRoleHelpsUs": MessageLookupByLibrary.simpleMessage(
            "Your role helps us provide the right experience for you.")
      };
}
