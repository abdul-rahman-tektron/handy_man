// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class AppLocalizations {
  AppLocalizations();

  static AppLocalizations? _current;

  static AppLocalizations get current {
    assert(_current != null,
        'No instance of AppLocalizations was loaded. Try to initialize the AppLocalizations delegate before accessing AppLocalizations.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<AppLocalizations> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = AppLocalizations();
      AppLocalizations._current = instance;

      return instance;
    });
  }

  static AppLocalizations of(BuildContext context) {
    final instance = AppLocalizations.maybeOf(context);
    assert(instance != null,
        'No instance of AppLocalizations present in the widget tree. Did you add AppLocalizations.delegate in localizationsDelegates?');
    return instance!;
  }

  static AppLocalizations? maybeOf(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  /// `Welcome to the App`
  String get welcome {
    return Intl.message(
      'Welcome to the App',
      name: 'welcome',
      desc: '',
      args: [],
    );
  }

  /// `Español`
  String get switchLng {
    return Intl.message(
      'Español',
      name: 'switchLng',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to HandyMan solutions`
  String get welcomeToCommunityApp {
    return Intl.message(
      'Welcome to HandyMan solutions',
      name: 'welcomeToCommunityApp',
      desc: '',
      args: [],
    );
  }

  /// `Connecting residents, services, and support—seamlessly in one app.`
  String get connectingResidents {
    return Intl.message(
      'Connecting residents, services, and support—seamlessly in one app.',
      name: 'connectingResidents',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Email or Phone number`
  String get emailOrPhone {
    return Intl.message(
      'Email or Phone number',
      name: 'emailOrPhone',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with UAE PASS`
  String get signInWithUaePass {
    return Intl.message(
      'Sign in with UAE PASS',
      name: 'signInWithUaePass',
      desc: '',
      args: [],
    );
  }

  /// `Login success!`
  String get loginSuccess {
    return Intl.message(
      'Login success!',
      name: 'loginSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Remember me`
  String get rememberMe {
    return Intl.message(
      'Remember me',
      name: 'rememberMe',
      desc: '',
      args: [],
    );
  }

  /// `Forget password?`
  String get forgetPassword {
    return Intl.message(
      'Forget password?',
      name: 'forgetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get dontHaveAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dontHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Switch Language -`
  String get changeLanguageTo {
    return Intl.message(
      'Switch Language -',
      name: 'changeLanguageTo',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get requiredField {
    return Intl.message(
      'This field is required',
      name: 'requiredField',
      desc: '',
      args: [],
    );
  }

  /// `Email is required`
  String get emailRequired {
    return Intl.message(
      'Email is required',
      name: 'emailRequired',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email address`
  String get invalidEmail {
    return Intl.message(
      'Invalid email address',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password is required`
  String get passwordRequired {
    return Intl.message(
      'Password is required',
      name: 'passwordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 6 characters`
  String get passwordTooShort {
    return Intl.message(
      'Password must be at least 6 characters',
      name: 'passwordTooShort',
      desc: '',
      args: [],
    );
  }

  /// `Mobile number is required`
  String get mobileRequired {
    return Intl.message(
      'Mobile number is required',
      name: 'mobileRequired',
      desc: '',
      args: [],
    );
  }

  /// `Invalid mobile number`
  String get invalidMobile {
    return Intl.message(
      'Invalid mobile number',
      name: 'invalidMobile',
      desc: '',
      args: [],
    );
  }

  /// `Please choose your role to proceed`
  String get pleaseChooseYourRole {
    return Intl.message(
      'Please choose your role to proceed',
      name: 'pleaseChooseYourRole',
      desc: '',
      args: [],
    );
  }

  /// `Your role helps us provide the right experience for you.`
  String get yourRoleHelpsUs {
    return Intl.message(
      'Your role helps us provide the right experience for you.',
      name: 'yourRoleHelpsUs',
      desc: '',
      args: [],
    );
  }

  /// `Tenant`
  String get tenant {
    return Intl.message(
      'Tenant',
      name: 'tenant',
      desc: '',
      args: [],
    );
  }

  /// `Owner`
  String get owner {
    return Intl.message(
      'Owner',
      name: 'owner',
      desc: '',
      args: [],
    );
  }

  /// `Vendor`
  String get vendor {
    return Intl.message(
      'Vendor',
      name: 'vendor',
      desc: '',
      args: [],
    );
  }

  /// `We’ve sent a 6-digit code to your registered email ID.`
  String get otpSentMessage {
    return Intl.message(
      'We’ve sent a 6-digit code to your registered email ID.',
      name: 'otpSentMessage',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your verification code`
  String get pleaseEnterVerificationCode {
    return Intl.message(
      'Please enter your verification code',
      name: 'pleaseEnterVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get verify {
    return Intl.message(
      'Verify',
      name: 'verify',
      desc: '',
      args: [],
    );
  }

  /// `Resend Code`
  String get resendCode {
    return Intl.message(
      'Resend Code',
      name: 'resendCode',
      desc: '',
      args: [],
    );
  }

  /// `Resend available in {seconds}s`
  String resendAvailableIn(Object seconds) {
    return Intl.message(
      'Resend available in ${seconds}s',
      name: 'resendAvailableIn',
      desc: '',
      args: [seconds],
    );
  }

  /// `Reset Password`
  String get resetPassword {
    return Intl.message(
      'Reset Password',
      name: 'resetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter and confirm your new password to complete the reset process.`
  String get resetPasswordDescription {
    return Intl.message(
      'Enter and confirm your new password to complete the reset process.',
      name: 'resetPasswordDescription',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Save Password`
  String get savePassword {
    return Intl.message(
      'Save Password',
      name: 'savePassword',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `For better security, use a mix of upper/lowercase letters, numbers, and special characters in your new password.`
  String get changePasswordDescription {
    return Intl.message(
      'For better security, use a mix of upper/lowercase letters, numbers, and special characters in your new password.',
      name: 'changePasswordDescription',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get currentPassword {
    return Intl.message(
      'Current Password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `You're about to delete your account and all associated data.`
  String get deleteAccountWarning {
    return Intl.message(
      'You\'re about to delete your account and all associated data.',
      name: 'deleteAccountWarning',
      desc: '',
      args: [],
    );
  }

  /// `This action is irreversible and will remove your profile, history, and preferences permanently.`
  String get deleteAccountIrreversible {
    return Intl.message(
      'This action is irreversible and will remove your profile, history, and preferences permanently.',
      name: 'deleteAccountIrreversible',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm by typing {email} below.`
  String deleteAccountConfirmText(Object email) {
    return Intl.message(
      'Please confirm by typing $email below.',
      name: 'deleteAccountConfirmText',
      desc: '',
      args: [email],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect Email Format`
  String get incorrectEmailFormat {
    return Intl.message(
      'Incorrect Email Format',
      name: 'incorrectEmailFormat',
      desc: '',
      args: [],
    );
  }

  /// `Page Not Found`
  String get pageNotFound {
    return Intl.message(
      'Page Not Found',
      name: 'pageNotFound',
      desc: '',
      args: [],
    );
  }

  /// `404 - The page you are looking for does not exist.`
  String get pageNotFoundDescription {
    return Intl.message(
      '404 - The page you are looking for does not exist.',
      name: 'pageNotFoundDescription',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get services {
    return Intl.message(
      'Services',
      name: 'services',
      desc: '',
      args: [],
    );
  }

  /// `Bookings`
  String get bookings {
    return Intl.message(
      'Bookings',
      name: 'bookings',
      desc: '',
      args: [],
    );
  }

  /// `Messages`
  String get messages {
    return Intl.message(
      'Messages',
      name: 'messages',
      desc: '',
      args: [],
    );
  }

  /// `Favorites`
  String get favorites {
    return Intl.message(
      'Favorites',
      name: 'favorites',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Edit Services`
  String get editServices {
    return Intl.message(
      'Edit Services',
      name: 'editServices',
      desc: '',
      args: [],
    );
  }

  /// `Change Language`
  String get changeLanguage {
    return Intl.message(
      'Change Language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message(
      'About',
      name: 'about',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Network Error`
  String get networkErrorTitle {
    return Intl.message(
      'Network Error',
      name: 'networkErrorTitle',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection.\nPlease check your connection and try again.`
  String get noInternetMessage {
    return Intl.message(
      'No internet connection.\nPlease check your connection and try again.',
      name: 'noInternetMessage',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message(
      'Retry',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `View Details`
  String get history_card_view_details {
    return Intl.message(
      'View Details',
      name: 'history_card_view_details',
      desc: '',
      args: [],
    );
  }

  /// `Book Again`
  String get history_card_book_again {
    return Intl.message(
      'Book Again',
      name: 'history_card_book_again',
      desc: '',
      args: [],
    );
  }

  /// `Select Location`
  String get selectLocation {
    return Intl.message(
      'Select Location',
      name: 'selectLocation',
      desc: '',
      args: [],
    );
  }

  /// `Search your address`
  String get searchYourAddress {
    return Intl.message(
      'Search your address',
      name: 'searchYourAddress',
      desc: '',
      args: [],
    );
  }

  /// `Custom Location`
  String get customLocation {
    return Intl.message(
      'Custom Location',
      name: 'customLocation',
      desc: '',
      args: [],
    );
  }

  /// `Unknown place`
  String get unknownPlace {
    return Intl.message(
      'Unknown place',
      name: 'unknownPlace',
      desc: '',
      args: [],
    );
  }

  /// `Lat`
  String get latShort {
    return Intl.message(
      'Lat',
      name: 'latShort',
      desc: '',
      args: [],
    );
  }

  /// `Lng`
  String get lngShort {
    return Intl.message(
      'Lng',
      name: 'lngShort',
      desc: '',
      args: [],
    );
  }

  /// `Building:`
  String get buildingColon {
    return Intl.message(
      'Building:',
      name: 'buildingColon',
      desc: '',
      args: [],
    );
  }

  /// `Block:`
  String get blockColon {
    return Intl.message(
      'Block:',
      name: 'blockColon',
      desc: '',
      args: [],
    );
  }

  /// `Community:`
  String get communityColon {
    return Intl.message(
      'Community:',
      name: 'communityColon',
      desc: '',
      args: [],
    );
  }

  /// `Select This Location`
  String get selectThisLocation {
    return Intl.message(
      'Select This Location',
      name: 'selectThisLocation',
      desc: '',
      args: [],
    );
  }

  /// `No quotations found`
  String get noQuotationsFound {
    return Intl.message(
      'No quotations found',
      name: 'noQuotationsFound',
      desc: '',
      args: [],
    );
  }

  /// `Quotation List`
  String get quotationList {
    return Intl.message(
      'Quotation List',
      name: 'quotationList',
      desc: '',
      args: [],
    );
  }

  /// `Quotation ID: {id}`
  String quotationId(Object id) {
    return Intl.message(
      'Quotation ID: $id',
      name: 'quotationId',
      desc: '',
      args: [id],
    );
  }

  /// `Quotation items`
  String get quotationItems {
    return Intl.message(
      'Quotation items',
      name: 'quotationItems',
      desc: '',
      args: [],
    );
  }

  /// `VAT 5%`
  String get vat5 {
    return Intl.message(
      'VAT 5%',
      name: 'vat5',
      desc: '',
      args: [],
    );
  }

  /// `Total (Incl. VAT)`
  String get totalInclVat {
    return Intl.message(
      'Total (Incl. VAT)',
      name: 'totalInclVat',
      desc: '',
      args: [],
    );
  }

  /// `Site Visit Status`
  String get siteVisitStatus {
    return Intl.message(
      'Site Visit Status',
      name: 'siteVisitStatus',
      desc: '',
      args: [],
    );
  }

  /// `The employee verification process is in progress. Once verification is complete, the employee will visit your site to carry out the inspection and provide you with the accurate quotation.`
  String get employeeVerificationInProgress {
    return Intl.message(
      'The employee verification process is in progress. Once verification is complete, the employee will visit your site to carry out the inspection and provide you with the accurate quotation.',
      name: 'employeeVerificationInProgress',
      desc: '',
      args: [],
    );
  }

  /// `Site Visit Requested by Vendor`
  String get siteVisitRequestedByVendor {
    return Intl.message(
      'Site Visit Requested by Vendor',
      name: 'siteVisitRequestedByVendor',
      desc: '',
      args: [],
    );
  }

  /// `Requested date: {date}`
  String requestedDate(Object date) {
    return Intl.message(
      'Requested date: $date',
      name: 'requestedDate',
      desc: '',
      args: [date],
    );
  }

  /// `The vendor cannot evaluate the issue remotely. For an accurate quotation, a site visit and inspection are required.`
  String get vendorCannotEvaluateRemotely {
    return Intl.message(
      'The vendor cannot evaluate the issue remotely. For an accurate quotation, a site visit and inspection are required.',
      name: 'vendorCannotEvaluateRemotely',
      desc: '',
      args: [],
    );
  }

  /// `Quotation declined`
  String get quotationDeclined {
    return Intl.message(
      'Quotation declined',
      name: 'quotationDeclined',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for vendor response. You have rejected the site visit request.`
  String get waitingForVendorResponseRejectedSiteVisit {
    return Intl.message(
      'Waiting for vendor response. You have rejected the site visit request.',
      name: 'waitingForVendorResponseRejectedSiteVisit',
      desc: '',
      args: [],
    );
  }

  /// `Vendor rejected your request`
  String get vendorRejectedYourRequest {
    return Intl.message(
      'Vendor rejected your request',
      name: 'vendorRejectedYourRequest',
      desc: '',
      args: [],
    );
  }

  /// `Quotation not provided yet`
  String get quotationNotProvidedYet {
    return Intl.message(
      'Quotation not provided yet',
      name: 'quotationNotProvidedYet',
      desc: '',
      args: [],
    );
  }

  /// `Remarks:`
  String get remarksColon {
    return Intl.message(
      'Remarks:',
      name: 'remarksColon',
      desc: '',
      args: [],
    );
  }

  /// `No requests found`
  String get noRequestsFound {
    return Intl.message(
      'No requests found',
      name: 'noRequestsFound',
      desc: '',
      args: [],
    );
  }

  /// `Job Request List`
  String get jobRequestList {
    return Intl.message(
      'Job Request List',
      name: 'jobRequestList',
      desc: '',
      args: [],
    );
  }

  /// `Site Visit Required`
  String get siteVisitRequired {
    return Intl.message(
      'Site Visit Required',
      name: 'siteVisitRequired',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message(
      'Categories',
      name: 'categories',
      desc: '',
      args: [],
    );
  }

  /// `View all`
  String get viewAll {
    return Intl.message(
      'View all',
      name: 'viewAll',
      desc: '',
      args: [],
    );
  }

  /// `New Service`
  String get newService {
    return Intl.message(
      'New Service',
      name: 'newService',
      desc: '',
      args: [],
    );
  }

  /// `Pending Quotation`
  String get pendingQuotation {
    return Intl.message(
      'Pending Quotation',
      name: 'pendingQuotation',
      desc: '',
      args: [],
    );
  }

  /// `Track Request`
  String get trackRequest {
    return Intl.message(
      'Track Request',
      name: 'trackRequest',
      desc: '',
      args: [],
    );
  }

  /// `Make Payment`
  String get makePayment {
    return Intl.message(
      'Make Payment',
      name: 'makePayment',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message(
      'Description',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `Show More`
  String get showMore {
    return Intl.message(
      'Show More',
      name: 'showMore',
      desc: '',
      args: [],
    );
  }

  /// `Show Less`
  String get showLess {
    return Intl.message(
      'Show Less',
      name: 'showLess',
      desc: '',
      args: [],
    );
  }

  /// `Ratings & Reviews`
  String get ratingsAndReviews {
    return Intl.message(
      'Ratings & Reviews',
      name: 'ratingsAndReviews',
      desc: '',
      args: [],
    );
  }

  /// `{days} days ago`
  String daysAgo(Object days) {
    return Intl.message(
      '$days days ago',
      name: 'daysAgo',
      desc: '',
      args: [days],
    );
  }

  /// `{count} reviews`
  String reviewsCount(Object count) {
    return Intl.message(
      '$count reviews',
      name: 'reviewsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} ratings and reviews`
  String ratingsAndReviewsCount(Object count) {
    return Intl.message(
      '$count ratings and reviews',
      name: 'ratingsAndReviewsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Enquire Now`
  String get enquireNow {
    return Intl.message(
      'Enquire Now',
      name: 'enquireNow',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message(
      'Search',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `Filter Services`
  String get filterServices {
    return Intl.message(
      'Filter Services',
      name: 'filterServices',
      desc: '',
      args: [],
    );
  }

  /// `Sort By`
  String get sortBy {
    return Intl.message(
      'Sort By',
      name: 'sortBy',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get category {
    return Intl.message(
      'Category',
      name: 'category',
      desc: '',
      args: [],
    );
  }

  /// `Select Category`
  String get selectCategory {
    return Intl.message(
      'Select Category',
      name: 'selectCategory',
      desc: '',
      args: [],
    );
  }

  /// `Price Range: AED {min} - AED {max}`
  String priceRangeWithAed(Object min, Object max) {
    return Intl.message(
      'Price Range: AED $min - AED $max',
      name: 'priceRangeWithAed',
      desc: '',
      args: [min, max],
    );
  }

  /// `Near 1km`
  String get near1km {
    return Intl.message(
      'Near 1km',
      name: 'near1km',
      desc: '',
      args: [],
    );
  }

  /// `Near 5km`
  String get near5km {
    return Intl.message(
      'Near 5km',
      name: 'near5km',
      desc: '',
      args: [],
    );
  }

  /// `Near 10km`
  String get near10km {
    return Intl.message(
      'Near 10km',
      name: 'near10km',
      desc: '',
      args: [],
    );
  }

  /// `Apply Filter`
  String get applyFilter {
    return Intl.message(
      'Apply Filter',
      name: 'applyFilter',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message(
      'Clear',
      name: 'clear',
      desc: '',
      args: [],
    );
  }

  /// `No jobs found`
  String get noJobsFound {
    return Intl.message(
      'No jobs found',
      name: 'noJobsFound',
      desc: '',
      args: [],
    );
  }

  /// `({count})`
  String reviewsCountParen(Object count) {
    return Intl.message(
      '($count)',
      name: 'reviewsCountParen',
      desc: '',
      args: [count],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message(
      'Submit',
      name: 'submit',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for using our service!`
  String get thankYouForUsingService {
    return Intl.message(
      'Thank you for using our service!',
      name: 'thankYouForUsingService',
      desc: '',
      args: [],
    );
  }

  /// `We value your feedback—please share your experience to help us improve in the future.`
  String get feedbackPrompt {
    return Intl.message(
      'We value your feedback—please share your experience to help us improve in the future.',
      name: 'feedbackPrompt',
      desc: '',
      args: [],
    );
  }

  /// `Feedback`
  String get feedback {
    return Intl.message(
      'Feedback',
      name: 'feedback',
      desc: '',
      args: [],
    );
  }

  /// `Add Feedback`
  String get addFeedback {
    return Intl.message(
      'Add Feedback',
      name: 'addFeedback',
      desc: '',
      args: [],
    );
  }

  /// `Payment Successful`
  String get paymentSuccessful {
    return Intl.message(
      'Payment Successful',
      name: 'paymentSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Very Bad`
  String get ratingVeryBad {
    return Intl.message(
      'Very Bad',
      name: 'ratingVeryBad',
      desc: '',
      args: [],
    );
  }

  /// `Poor`
  String get ratingPoor {
    return Intl.message(
      'Poor',
      name: 'ratingPoor',
      desc: '',
      args: [],
    );
  }

  /// `Neutral`
  String get ratingNeutral {
    return Intl.message(
      'Neutral',
      name: 'ratingNeutral',
      desc: '',
      args: [],
    );
  }

  /// `Good`
  String get ratingGood {
    return Intl.message(
      'Good',
      name: 'ratingGood',
      desc: '',
      args: [],
    );
  }

  /// `Excellent`
  String get ratingExcellent {
    return Intl.message(
      'Excellent',
      name: 'ratingExcellent',
      desc: '',
      args: [],
    );
  }

  /// `No previous jobs`
  String get noPreviousJobs {
    return Intl.message(
      'No previous jobs',
      name: 'noPreviousJobs',
      desc: '',
      args: [],
    );
  }

  /// `Rebook Service`
  String get rebookService {
    return Intl.message(
      'Rebook Service',
      name: 'rebookService',
      desc: '',
      args: [],
    );
  }

  /// `Contact:`
  String get contactColon {
    return Intl.message(
      'Contact:',
      name: 'contactColon',
      desc: '',
      args: [],
    );
  }

  /// `Work Details`
  String get workDetails {
    return Intl.message(
      'Work Details',
      name: 'workDetails',
      desc: '',
      args: [],
    );
  }

  /// `Employee Name:`
  String get employeeNameColon {
    return Intl.message(
      'Employee Name:',
      name: 'employeeNameColon',
      desc: '',
      args: [],
    );
  }

  /// `Billing`
  String get billing {
    return Intl.message(
      'Billing',
      name: 'billing',
      desc: '',
      args: [],
    );
  }

  /// `Total Amount:`
  String get totalAmountColon {
    return Intl.message(
      'Total Amount:',
      name: 'totalAmountColon',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method:`
  String get paymentMethodColon {
    return Intl.message(
      'Payment Method:',
      name: 'paymentMethodColon',
      desc: '',
      args: [],
    );
  }

  /// `Download Invoice`
  String get downloadInvoice {
    return Intl.message(
      'Download Invoice',
      name: 'downloadInvoice',
      desc: '',
      args: [],
    );
  }

  /// `Compare Images`
  String get compareImages {
    return Intl.message(
      'Compare Images',
      name: 'compareImages',
      desc: '',
      args: [],
    );
  }

  /// `Rework`
  String get rework {
    return Intl.message(
      'Rework',
      name: 'rework',
      desc: '',
      args: [],
    );
  }

  /// `Before & After Images`
  String get beforeAfterImages {
    return Intl.message(
      'Before & After Images',
      name: 'beforeAfterImages',
      desc: '',
      args: [],
    );
  }

  /// `No image pairs available`
  String get noImagePairsAvailable {
    return Intl.message(
      'No image pairs available',
      name: 'noImagePairsAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Compare`
  String get compare {
    return Intl.message(
      'Compare',
      name: 'compare',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for booking!`
  String get thankYouForBooking {
    return Intl.message(
      'Thank you for booking!',
      name: 'thankYouForBooking',
      desc: '',
      args: [],
    );
  }

  /// `Estimated service time by {date}`
  String estimatedServiceTimeBy(Object date) {
    return Intl.message(
      'Estimated service time by $date',
      name: 'estimatedServiceTimeBy',
      desc: '',
      args: [date],
    );
  }

  /// `Booking ID:`
  String get bookingIdColon {
    return Intl.message(
      'Booking ID:',
      name: 'bookingIdColon',
      desc: '',
      args: [],
    );
  }

  /// `You will receive an email at`
  String get youWillReceiveEmailAt {
    return Intl.message(
      'You will receive an email at',
      name: 'youWillReceiveEmailAt',
      desc: '',
      args: [],
    );
  }

  /// `To change or cancel booking go to Booking History`
  String get changeOrCancelGoToHistory {
    return Intl.message(
      'To change or cancel booking go to Booking History',
      name: 'changeOrCancelGoToHistory',
      desc: '',
      args: [],
    );
  }

  /// `Back to Services`
  String get backToServices {
    return Intl.message(
      'Back to Services',
      name: 'backToServices',
      desc: '',
      args: [],
    );
  }

  /// `Request sent successfully`
  String get requestSentSuccessfully {
    return Intl.message(
      'Request sent successfully',
      name: 'requestSentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Your job request has been submitted to the selected vendors.`
  String get jobRequestSubmittedToVendors {
    return Intl.message(
      'Your job request has been submitted to the selected vendors.',
      name: 'jobRequestSubmittedToVendors',
      desc: '',
      args: [],
    );
  }

  /// `Request ID:`
  String get requestIdColon {
    return Intl.message(
      'Request ID:',
      name: 'requestIdColon',
      desc: '',
      args: [],
    );
  }

  /// `We are now collecting the best quotations for your request. This may take a short while.`
  String get collectingBestQuotations {
    return Intl.message(
      'We are now collecting the best quotations for your request. This may take a short while.',
      name: 'collectingBestQuotations',
      desc: '',
      args: [],
    );
  }

  /// `You will be notified as soon as vendors respond.`
  String get vendorsWillNotify {
    return Intl.message(
      'You will be notified as soon as vendors respond.',
      name: 'vendorsWillNotify',
      desc: '',
      args: [],
    );
  }

  /// `You can monitor the progress anytime from the {section} section.`
  String monitorProgressFromSection(Object section) {
    return Intl.message(
      'You can monitor the progress anytime from the $section section.',
      name: 'monitorProgressFromSection',
      desc: '',
      args: [section],
    );
  }

  /// `Dashboard`
  String get dashboardSection {
    return Intl.message(
      'Dashboard',
      name: 'dashboardSection',
      desc: '',
      args: [],
    );
  }

  /// `Back to Dashboard`
  String get backToDashboard {
    return Intl.message(
      'Back to Dashboard',
      name: 'backToDashboard',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Aboard!`
  String get vendor_onboard_title {
    return Intl.message(
      'Welcome Aboard!',
      name: 'vendor_onboard_title',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get vendor_onboard_description_label {
    return Intl.message(
      'Description',
      name: 'vendor_onboard_description_label',
      desc: '',
      args: [],
    );
  }

  /// `Upload Image\nRecommended: 500x500px, PNG/JPG`
  String get vendor_onboard_upload_image_placeholder {
    return Intl.message(
      'Upload Image\\nRecommended: 500x500px, PNG/JPG',
      name: 'vendor_onboard_upload_image_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Upload the Company Logo`
  String get vendor_onboard_logo_title {
    return Intl.message(
      'Upload the Company Logo',
      name: 'vendor_onboard_logo_title',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get vendor_onboard_submit {
    return Intl.message(
      'Submit',
      name: 'vendor_onboard_submit',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get vendor_onboard_back {
    return Intl.message(
      'Back',
      name: 'vendor_onboard_back',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get stepCategory {
    return Intl.message(
      'Category',
      name: 'stepCategory',
      desc: '',
      args: [],
    );
  }

  /// `Service Type`
  String get stepServiceType {
    return Intl.message(
      'Service Type',
      name: 'stepServiceType',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get stepDetails {
    return Intl.message(
      'Details',
      name: 'stepDetails',
      desc: '',
      args: [],
    );
  }

  /// `Select Service Type`
  String get selectServiceType {
    return Intl.message(
      'Select Service Type',
      name: 'selectServiceType',
      desc: '',
      args: [],
    );
  }

  /// `Select Specific Service`
  String get selectSpecificService {
    return Intl.message(
      'Select Specific Service',
      name: 'selectSpecificService',
      desc: '',
      args: [],
    );
  }

  /// `Preferred Date & Time`
  String get preferredDateTime {
    return Intl.message(
      'Preferred Date & Time',
      name: 'preferredDateTime',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get select {
    return Intl.message(
      'Select',
      name: 'select',
      desc: '',
      args: [],
    );
  }

  /// `5x xxx xxxx`
  String get mobileHintUAE {
    return Intl.message(
      '5x xxx xxxx',
      name: 'mobileHintUAE',
      desc: '',
      args: [],
    );
  }

  /// `Short description…`
  String get jobDescriptionHint {
    return Intl.message(
      'Short description…',
      name: 'jobDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `Add photo/video (optional)`
  String get addMediaOptional {
    return Intl.message(
      'Add photo/video (optional)',
      name: 'addMediaOptional',
      desc: '',
      args: [],
    );
  }

  /// `Initiate Payment`
  String get initiatePayment {
    return Intl.message(
      'Initiate Payment',
      name: 'initiatePayment',
      desc: '',
      args: [],
    );
  }

  /// `Verify Progress`
  String get verifyProgress {
    return Intl.message(
      'Verify Progress',
      name: 'verifyProgress',
      desc: '',
      args: [],
    );
  }

  /// `Note: The job is on hold due to a pending issue.`
  String get holdNote {
    return Intl.message(
      'Note: The job is on hold due to a pending issue.',
      name: 'holdNote',
      desc: '',
      args: [],
    );
  }

  /// `Estimated Arrival:`
  String get estimatedArrivalLabel {
    return Intl.message(
      'Estimated Arrival:',
      name: 'estimatedArrivalLabel',
      desc: '',
      args: [],
    );
  }

  /// `#{{id}}`
  String jobIdFormat(Object id) {
    return Intl.message(
      '#{$id}',
      name: 'jobIdFormat',
      desc: '',
      args: [id],
    );
  }

  /// `No ongoing jobs.`
  String get noOngoingJobs {
    return Intl.message(
      'No ongoing jobs.',
      name: 'noOngoingJobs',
      desc: '',
      args: [],
    );
  }

  /// `Service Details`
  String get payment_service_details {
    return Intl.message(
      'Service Details',
      name: 'payment_service_details',
      desc: '',
      args: [],
    );
  }

  /// `#{jobId}`
  String payment_job_id_format(Object jobId) {
    return Intl.message(
      '#$jobId',
      name: 'payment_job_id_format',
      desc: '',
      args: [jobId],
    );
  }

  /// `Price Breakdown`
  String get payment_price_breakdown {
    return Intl.message(
      'Price Breakdown',
      name: 'payment_price_breakdown',
      desc: '',
      args: [],
    );
  }

  /// `(x{count})`
  String payment_line_qty_suffix(Object count) {
    return Intl.message(
      '(x$count)',
      name: 'payment_line_qty_suffix',
      desc: '',
      args: [count],
    );
  }

  /// `Subtotal`
  String get payment_subtotal {
    return Intl.message(
      'Subtotal',
      name: 'payment_subtotal',
      desc: '',
      args: [],
    );
  }

  /// `VAT`
  String get payment_vat {
    return Intl.message(
      'VAT',
      name: 'payment_vat',
      desc: '',
      args: [],
    );
  }

  /// `TOTAL`
  String get payment_total {
    return Intl.message(
      'TOTAL',
      name: 'payment_total',
      desc: '',
      args: [],
    );
  }

  /// `Promo Code`
  String get payment_promo_code {
    return Intl.message(
      'Promo Code',
      name: 'payment_promo_code',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get payment_apply {
    return Intl.message(
      'Apply',
      name: 'payment_apply',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get payment_method {
    return Intl.message(
      'Payment Method',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Card Details`
  String get payment_card_details {
    return Intl.message(
      'Card Details',
      name: 'payment_card_details',
      desc: '',
      args: [],
    );
  }

  /// `Card Number`
  String get payment_card_number {
    return Intl.message(
      'Card Number',
      name: 'payment_card_number',
      desc: '',
      args: [],
    );
  }

  /// `Expiry Date`
  String get payment_expiry_date {
    return Intl.message(
      'Expiry Date',
      name: 'payment_expiry_date',
      desc: '',
      args: [],
    );
  }

  /// `CVV`
  String get payment_cvv {
    return Intl.message(
      'CVV',
      name: 'payment_cvv',
      desc: '',
      args: [],
    );
  }

  /// `Cardholder Name`
  String get payment_cardholder_name {
    return Intl.message(
      'Cardholder Name',
      name: 'payment_cardholder_name',
      desc: '',
      args: [],
    );
  }

  /// `Contact Info`
  String get payment_contact_info {
    return Intl.message(
      'Contact Info',
      name: 'payment_contact_info',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get payment_phone_number {
    return Intl.message(
      'Phone Number',
      name: 'payment_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get payment_email_address {
    return Intl.message(
      'Email Address',
      name: 'payment_email_address',
      desc: '',
      args: [],
    );
  }

  /// `By proceeding, you authorize us to charge the displayed amount to your selected payment method.`
  String get payment_terms_1 {
    return Intl.message(
      'By proceeding, you authorize us to charge the displayed amount to your selected payment method.',
      name: 'payment_terms_1',
      desc: '',
      args: [],
    );
  }

  /// `All payments are final and non-refundable unless required by applicable law.`
  String get payment_terms_2 {
    return Intl.message(
      'All payments are final and non-refundable unless required by applicable law.',
      name: 'payment_terms_2',
      desc: '',
      args: [],
    );
  }

  /// `Service fulfillment is subject to availability and scheduling constraints.`
  String get payment_terms_3 {
    return Intl.message(
      'Service fulfillment is subject to availability and scheduling constraints.',
      name: 'payment_terms_3',
      desc: '',
      args: [],
    );
  }

  /// `We are not responsible for delays or interruptions caused by factors beyond our control (e.g., technical issues, third-party providers).`
  String get payment_terms_4 {
    return Intl.message(
      'We are not responsible for delays or interruptions caused by factors beyond our control (e.g., technical issues, third-party providers).',
      name: 'payment_terms_4',
      desc: '',
      args: [],
    );
  }

  /// `Your contact details may be used solely for transactional communication and service updates.`
  String get payment_terms_5 {
    return Intl.message(
      'Your contact details may be used solely for transactional communication and service updates.',
      name: 'payment_terms_5',
      desc: '',
      args: [],
    );
  }

  /// `By completing this payment, you acknowledge that you have read and agreed to these Terms & Conditions.`
  String get payment_terms_6 {
    return Intl.message(
      'By completing this payment, you acknowledge that you have read and agreed to these Terms & Conditions.',
      name: 'payment_terms_6',
      desc: '',
      args: [],
    );
  }

  /// `Show more`
  String get payment_show_more {
    return Intl.message(
      'Show more',
      name: 'payment_show_more',
      desc: '',
      args: [],
    );
  }

  /// `Show less`
  String get payment_show_less {
    return Intl.message(
      'Show less',
      name: 'payment_show_less',
      desc: '',
      args: [],
    );
  }

  /// `PAY {amount}`
  String payment_pay_cta(Object amount) {
    return Intl.message(
      'PAY $amount',
      name: 'payment_pay_cta',
      desc: '',
      args: [amount],
    );
  }

  /// `Top Vendors`
  String get top_vendors_title {
    return Intl.message(
      'Top Vendors',
      name: 'top_vendors_title',
      desc: '',
      args: [],
    );
  }

  /// `{count} vendors selected`
  String top_vendors_selected_count(Object count) {
    return Intl.message(
      '$count vendors selected',
      name: 'top_vendors_selected_count',
      desc: '',
      args: [count],
    );
  }

  /// `Select Vendors to provide the best quotation for the Service`
  String get top_vendors_subheading {
    return Intl.message(
      'Select Vendors to provide the best quotation for the Service',
      name: 'top_vendors_subheading',
      desc: '',
      args: [],
    );
  }

  /// `No vendors found for this service`
  String get top_vendors_no_data {
    return Intl.message(
      'No vendors found for this service',
      name: 'top_vendors_no_data',
      desc: '',
      args: [],
    );
  }

  /// `Proceed`
  String get top_vendors_proceed {
    return Intl.message(
      'Proceed',
      name: 'top_vendors_proceed',
      desc: '',
      args: [],
    );
  }

  /// `Vendor Name`
  String get top_vendors_default_vendor_name {
    return Intl.message(
      'Vendor Name',
      name: 'top_vendors_default_vendor_name',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get top_vendors_default_address {
    return Intl.message(
      'Address',
      name: 'top_vendors_default_address',
      desc: '',
      args: [],
    );
  }

  /// `Distance unavailable`
  String get top_vendors_distance_unavailable {
    return Intl.message(
      'Distance unavailable',
      name: 'top_vendors_distance_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Job`
  String get tracking_footer_cancel {
    return Intl.message(
      'Cancel Job',
      name: 'tracking_footer_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Call - {name}`
  String tracking_footer_call_with_name(Object name) {
    return Intl.message(
      'Call - $name',
      name: 'tracking_footer_call_with_name',
      desc: '',
      args: [name],
    );
  }

  /// `Est. Distance:`
  String get tracking_est_distance {
    return Intl.message(
      'Est. Distance:',
      name: 'tracking_est_distance',
      desc: '',
      args: [],
    );
  }

  /// `Est. Duration:`
  String get tracking_est_duration {
    return Intl.message(
      'Est. Duration:',
      name: 'tracking_est_duration',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get tracking_loading {
    return Intl.message(
      'Loading...',
      name: 'tracking_loading',
      desc: '',
      args: [],
    );
  }

  /// `Close map`
  String get tracking_close_map {
    return Intl.message(
      'Close map',
      name: 'tracking_close_map',
      desc: '',
      args: [],
    );
  }

  /// `Address Details`
  String get registration_address_title {
    return Intl.message(
      'Address Details',
      name: 'registration_address_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter Community`
  String get registration_hint_community {
    return Intl.message(
      'Enter Community',
      name: 'registration_hint_community',
      desc: '',
      args: [],
    );
  }

  /// `By creating this accounts means you agree to the Terms and Conditions, and our Privacy Policy`
  String get registration_privacy_text {
    return Intl.message(
      'By creating this accounts means you agree to the Terms and Conditions, and our Privacy Policy',
      name: 'registration_privacy_text',
      desc: '',
      args: [],
    );
  }

  /// `Bank Details`
  String get vendor_bank_title {
    return Intl.message(
      'Bank Details',
      name: 'vendor_bank_title',
      desc: '',
      args: [],
    );
  }

  /// `Bank Name`
  String get vendor_bank_name {
    return Intl.message(
      'Bank Name',
      name: 'vendor_bank_name',
      desc: '',
      args: [],
    );
  }

  /// `Branch`
  String get vendor_bank_branch {
    return Intl.message(
      'Branch',
      name: 'vendor_bank_branch',
      desc: '',
      args: [],
    );
  }

  /// `Account Number`
  String get vendor_bank_account_number {
    return Intl.message(
      'Account Number',
      name: 'vendor_bank_account_number',
      desc: '',
      args: [],
    );
  }

  /// `iBan Number`
  String get vendor_bank_iban {
    return Intl.message(
      'iBan Number',
      name: 'vendor_bank_iban',
      desc: '',
      args: [],
    );
  }

  /// `Swift / BIC Number`
  String get vendor_bank_swift_bic {
    return Intl.message(
      'Swift / BIC Number',
      name: 'vendor_bank_swift_bic',
      desc: '',
      args: [],
    );
  }

  /// `By creating this accounts means you agree to the Terms and Conditions, and our Privacy Policy`
  String get vendor_bank_privacy_consent {
    return Intl.message(
      'By creating this accounts means you agree to the Terms and Conditions, and our Privacy Policy',
      name: 'vendor_bank_privacy_consent',
      desc: '',
      args: [],
    );
  }

  /// `Sign up`
  String get vendor_bank_cta_signup {
    return Intl.message(
      'Sign up',
      name: 'vendor_bank_cta_signup',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get vendor_bank_already_account {
    return Intl.message(
      'Already have an account? ',
      name: 'vendor_bank_already_account',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get vendor_bank_sign_in {
    return Intl.message(
      'Sign in',
      name: 'vendor_bank_sign_in',
      desc: '',
      args: [],
    );
  }

  /// `Trading Details`
  String get vendor_trading_title {
    return Intl.message(
      'Trading Details',
      name: 'vendor_trading_title',
      desc: '',
      args: [],
    );
  }

  /// `Trade License number`
  String get vendor_trade_license_number_label {
    return Intl.message(
      'Trade License number',
      name: 'vendor_trade_license_number_label',
      desc: '',
      args: [],
    );
  }

  /// `Trade License Expiry Date`
  String get vendor_trade_license_expiry_label {
    return Intl.message(
      'Trade License Expiry Date',
      name: 'vendor_trade_license_expiry_label',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Community App`
  String get welcome_to_community_app {
    return Intl.message(
      'Welcome to Community App',
      name: 'welcome_to_community_app',
      desc: '',
      args: [],
    );
  }

  /// `Connecting residents…`
  String get connecting_residents_alt {
    return Intl.message(
      'Connecting residents…',
      name: 'connecting_residents_alt',
      desc: '',
      args: [],
    );
  }

  /// `Create Your Account`
  String get registration_create_account_title {
    return Intl.message(
      'Create Your Account',
      name: 'registration_create_account_title',
      desc: '',
      args: [],
    );
  }

  /// `One account, endless possibilities.`
  String get registration_create_account_subtitle {
    return Intl.message(
      'One account, endless possibilities.',
      name: 'registration_create_account_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Dashboard`
  String get vendor_appbar_title {
    return Intl.message(
      'Dashboard',
      name: 'vendor_appbar_title',
      desc: '',
      args: [],
    );
  }

  /// `Menu`
  String get vendor_drawer_title {
    return Intl.message(
      'Menu',
      name: 'vendor_drawer_title',
      desc: '',
      args: [],
    );
  }

  /// `Quick Stats`
  String get vendor_dashboard_quick_stats {
    return Intl.message(
      'Quick Stats',
      name: 'vendor_dashboard_quick_stats',
      desc: '',
      args: [],
    );
  }

  /// `Trade License Status`
  String get vendor_dashboard_trade_license_status {
    return Intl.message(
      'Trade License Status',
      name: 'vendor_dashboard_trade_license_status',
      desc: '',
      args: [],
    );
  }

  /// `License ID`
  String get vendor_dashboard_license_id {
    return Intl.message(
      'License ID',
      name: 'vendor_dashboard_license_id',
      desc: '',
      args: [],
    );
  }

  /// `Expiry Date`
  String get vendor_dashboard_expiry_date {
    return Intl.message(
      'Expiry Date',
      name: 'vendor_dashboard_expiry_date',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get vendor_dashboard_status {
    return Intl.message(
      'Status',
      name: 'vendor_dashboard_status',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get vendor_dashboard_status_active {
    return Intl.message(
      'Active',
      name: 'vendor_dashboard_status_active',
      desc: '',
      args: [],
    );
  }

  /// `Inactive`
  String get vendor_dashboard_status_inactive {
    return Intl.message(
      'Inactive',
      name: 'vendor_dashboard_status_inactive',
      desc: '',
      args: [],
    );
  }

  /// `Quick Actions`
  String get vendor_dashboard_quick_actions {
    return Intl.message(
      'Quick Actions',
      name: 'vendor_dashboard_quick_actions',
      desc: '',
      args: [],
    );
  }

  /// `View New Request`
  String get vendor_dashboard_action_view_new_request {
    return Intl.message(
      'View New Request',
      name: 'vendor_dashboard_action_view_new_request',
      desc: '',
      args: [],
    );
  }

  /// `Manage Quotation`
  String get vendor_dashboard_action_manage_quotation {
    return Intl.message(
      'Manage Quotation',
      name: 'vendor_dashboard_action_manage_quotation',
      desc: '',
      args: [],
    );
  }

  /// `Assign Employee`
  String get vendor_dashboard_action_assign_employee {
    return Intl.message(
      'Assign Employee',
      name: 'vendor_dashboard_action_assign_employee',
      desc: '',
      args: [],
    );
  }

  /// `Service History`
  String get vendor_dashboard_action_service_history {
    return Intl.message(
      'Service History',
      name: 'vendor_dashboard_action_service_history',
      desc: '',
      args: [],
    );
  }

  /// `Jobs`
  String get vendor_dashboard_pie_label_jobs {
    return Intl.message(
      'Jobs',
      name: 'vendor_dashboard_pie_label_jobs',
      desc: '',
      args: [],
    );
  }

  /// `Accepted`
  String get vendor_dashboard_pie_accepted {
    return Intl.message(
      'Accepted',
      name: 'vendor_dashboard_pie_accepted',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get vendor_dashboard_pie_rejected {
    return Intl.message(
      'Rejected',
      name: 'vendor_dashboard_pie_rejected',
      desc: '',
      args: [],
    );
  }

  /// `No job history.`
  String get vendor_job_history_empty {
    return Intl.message(
      'No job history.',
      name: 'vendor_job_history_empty',
      desc: '',
      args: [],
    );
  }

  /// `AED`
  String get currency_aed {
    return Intl.message(
      'AED',
      name: 'currency_aed',
      desc: '',
      args: [],
    );
  }

  /// `Job History Detail`
  String get vendor_job_history_detail_title {
    return Intl.message(
      'Job History Detail',
      name: 'vendor_job_history_detail_title',
      desc: '',
      args: [],
    );
  }

  /// `Before & After Photos`
  String get vendor_job_history_detail_before_after {
    return Intl.message(
      'Before & After Photos',
      name: 'vendor_job_history_detail_before_after',
      desc: '',
      args: [],
    );
  }

  /// `Total Amount`
  String get vendor_job_history_detail_total_amount {
    return Intl.message(
      'Total Amount',
      name: 'vendor_job_history_detail_total_amount',
      desc: '',
      args: [],
    );
  }

  /// `No quotations sent.`
  String get sent_quotations_empty {
    return Intl.message(
      'No quotations sent.',
      name: 'sent_quotations_empty',
      desc: '',
      args: [],
    );
  }

  /// `AED`
  String get quotation_card_amount_label {
    return Intl.message(
      'AED',
      name: 'quotation_card_amount_label',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get quotation_card_status_rejected {
    return Intl.message(
      'Rejected',
      name: 'quotation_card_status_rejected',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get quotation_card_status_approved {
    return Intl.message(
      'Approved',
      name: 'quotation_card_status_approved',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get quotation_card_status_pending {
    return Intl.message(
      'Pending',
      name: 'quotation_card_status_pending',
      desc: '',
      args: [],
    );
  }

  /// `No site visit requests`
  String get site_visit_empty {
    return Intl.message(
      'No site visit requests',
      name: 'site_visit_empty',
      desc: '',
      args: [],
    );
  }

  /// `Assign Employee`
  String get site_visit_assign_employee {
    return Intl.message(
      'Assign Employee',
      name: 'site_visit_assign_employee',
      desc: '',
      args: [],
    );
  }

  /// `Submit Employees`
  String get site_visit_submit_employees {
    return Intl.message(
      'Submit Employees',
      name: 'site_visit_submit_employees',
      desc: '',
      args: [],
    );
  }

  /// `Update Quotation`
  String get site_visit_update_quotation {
    return Intl.message(
      'Update Quotation',
      name: 'site_visit_update_quotation',
      desc: '',
      args: [],
    );
  }

  /// `Back to Home`
  String get site_visit_back_home {
    return Intl.message(
      'Back to Home',
      name: 'site_visit_back_home',
      desc: '',
      args: [],
    );
  }

  /// `Decline`
  String get site_visit_decline {
    return Intl.message(
      'Decline',
      name: 'site_visit_decline',
      desc: '',
      args: [],
    );
  }

  /// `No employees added yet.`
  String get site_visit_no_employees {
    return Intl.message(
      'No employees added yet.',
      name: 'site_visit_no_employees',
      desc: '',
      args: [],
    );
  }

  /// `Add Employee`
  String get site_visit_add_employee {
    return Intl.message(
      'Add Employee',
      name: 'site_visit_add_employee',
      desc: '',
      args: [],
    );
  }

  /// `Assigned Employees`
  String get site_visit_assigned_employees {
    return Intl.message(
      'Assigned Employees',
      name: 'site_visit_assigned_employees',
      desc: '',
      args: [],
    );
  }

  /// `Quotation has been submitted.`
  String get site_visit_quotation_submitted {
    return Intl.message(
      'Quotation has been submitted.',
      name: 'site_visit_quotation_submitted',
      desc: '',
      args: [],
    );
  }

  /// `Site Visit Rejected`
  String get site_visit_badge_rejected {
    return Intl.message(
      'Site Visit Rejected',
      name: 'site_visit_badge_rejected',
      desc: '',
      args: [],
    );
  }

  /// `Site Visit Accepted`
  String get site_visit_badge_accepted {
    return Intl.message(
      'Site Visit Accepted',
      name: 'site_visit_badge_accepted',
      desc: '',
      args: [],
    );
  }

  /// `Site Visit Requested`
  String get site_visit_badge_requested {
    return Intl.message(
      'Site Visit Requested',
      name: 'site_visit_badge_requested',
      desc: '',
      args: [],
    );
  }

  /// `Quotation Details`
  String get quotation_details_title {
    return Intl.message(
      'Quotation Details',
      name: 'quotation_details_title',
      desc: '',
      args: [],
    );
  }

  /// `Quotation Breakdown`
  String get quotation_breakdown_title {
    return Intl.message(
      'Quotation Breakdown',
      name: 'quotation_breakdown_title',
      desc: '',
      args: [],
    );
  }

  /// `Notes:`
  String get notes_title {
    return Intl.message(
      'Notes:',
      name: 'notes_title',
      desc: '',
      args: [],
    );
  }

  /// `Subtotal`
  String get subtotal_label {
    return Intl.message(
      'Subtotal',
      name: 'subtotal_label',
      desc: '',
      args: [],
    );
  }

  /// `VAT (5%)`
  String get vat_label {
    return Intl.message(
      'VAT (5%)',
      name: 'vat_label',
      desc: '',
      args: [],
    );
  }

  /// `Grand Total`
  String get grand_total_label {
    return Intl.message(
      'Grand Total',
      name: 'grand_total_label',
      desc: '',
      args: [],
    );
  }

  /// `Material Details`
  String get quotation_material_title {
    return Intl.message(
      'Material Details',
      name: 'quotation_material_title',
      desc: '',
      args: [],
    );
  }

  /// `Service Details`
  String get quotation_service_title {
    return Intl.message(
      'Service Details',
      name: 'quotation_service_title',
      desc: '',
      args: [],
    );
  }

  /// `Add Material Row`
  String get quotation_add_material_row {
    return Intl.message(
      'Add Material Row',
      name: 'quotation_add_material_row',
      desc: '',
      args: [],
    );
  }

  /// `Add Service Row`
  String get quotation_add_service_row {
    return Intl.message(
      'Add Service Row',
      name: 'quotation_add_service_row',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get quotation_table_description {
    return Intl.message(
      'Description',
      name: 'quotation_table_description',
      desc: '',
      args: [],
    );
  }

  /// `Qty`
  String get quotation_table_qty {
    return Intl.message(
      'Qty',
      name: 'quotation_table_qty',
      desc: '',
      args: [],
    );
  }

  /// `Unit Price`
  String get quotation_table_unit_price {
    return Intl.message(
      'Unit Price',
      name: 'quotation_table_unit_price',
      desc: '',
      args: [],
    );
  }

  /// `Charges`
  String get quotation_table_charges {
    return Intl.message(
      'Charges',
      name: 'quotation_table_charges',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get quotation_table_total {
    return Intl.message(
      'Total',
      name: 'quotation_table_total',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get quotation_notes_label {
    return Intl.message(
      'Notes',
      name: 'quotation_notes_label',
      desc: '',
      args: [],
    );
  }

  /// `Add any additional notes here`
  String get quotation_notes_hint {
    return Intl.message(
      'Add any additional notes here',
      name: 'quotation_notes_hint',
      desc: '',
      args: [],
    );
  }

  /// `Subtotal`
  String get price_subtotal {
    return Intl.message(
      'Subtotal',
      name: 'price_subtotal',
      desc: '',
      args: [],
    );
  }

  /// `VAT (5%)`
  String get price_vat_with_rate {
    return Intl.message(
      'VAT (5%)',
      name: 'price_vat_with_rate',
      desc: '',
      args: [],
    );
  }

  /// `Grand Total`
  String get price_grand_total {
    return Intl.message(
      'Grand Total',
      name: 'price_grand_total',
      desc: '',
      args: [],
    );
  }

  /// `Submit Quotation`
  String get submit_quotation_button {
    return Intl.message(
      'Submit Quotation',
      name: 'submit_quotation_button',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get common_full_name {
    return Intl.message(
      'Full Name',
      name: 'common_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get common_email {
    return Intl.message(
      'Email',
      name: 'common_email',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get common_mobile_number {
    return Intl.message(
      'Mobile Number',
      name: 'common_mobile_number',
      desc: '',
      args: [],
    );
  }

  /// `User ID`
  String get common_user_id {
    return Intl.message(
      'User ID',
      name: 'common_user_id',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get common_password {
    return Intl.message(
      'Password',
      name: 'common_password',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get common_sign_in {
    return Intl.message(
      'Sign in',
      name: 'common_sign_in',
      desc: '',
      args: [],
    );
  }

  /// `Sign up`
  String get common_sign_up {
    return Intl.message(
      'Sign up',
      name: 'common_sign_up',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get common_next {
    return Intl.message(
      'Next',
      name: 'common_next',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get common_back {
    return Intl.message(
      'Back',
      name: 'common_back',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get common_save {
    return Intl.message(
      'Save',
      name: 'common_save',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get common_cancel {
    return Intl.message(
      'Cancel',
      name: 'common_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get common_logout {
    return Intl.message(
      'Logout',
      name: 'common_logout',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get common_address {
    return Intl.message(
      'Address',
      name: 'common_address',
      desc: '',
      args: [],
    );
  }

  /// `Building`
  String get common_building {
    return Intl.message(
      'Building',
      name: 'common_building',
      desc: '',
      args: [],
    );
  }

  /// `Block`
  String get common_block {
    return Intl.message(
      'Block',
      name: 'common_block',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get common_category {
    return Intl.message(
      'Category',
      name: 'common_category',
      desc: '',
      args: [],
    );
  }

  /// `Dashboard`
  String get common_dashboard {
    return Intl.message(
      'Dashboard',
      name: 'common_dashboard',
      desc: '',
      args: [],
    );
  }

  /// `Service Name`
  String get common_service_name {
    return Intl.message(
      'Service Name',
      name: 'common_service_name',
      desc: '',
      args: [],
    );
  }

  /// `Customer Name`
  String get common_customer_name {
    return Intl.message(
      'Customer Name',
      name: 'common_customer_name',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get common_phone {
    return Intl.message(
      'Phone',
      name: 'common_phone',
      desc: '',
      args: [],
    );
  }

  /// `View Details`
  String get common_view_details {
    return Intl.message(
      'View Details',
      name: 'common_view_details',
      desc: '',
      args: [],
    );
  }

  /// `Priority`
  String get common_priority {
    return Intl.message(
      'Priority',
      name: 'common_priority',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get common_status {
    return Intl.message(
      'Status',
      name: 'common_status',
      desc: '',
      args: [],
    );
  }

  /// `Requested`
  String get common_requested {
    return Intl.message(
      'Requested',
      name: 'common_requested',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get common_completed {
    return Intl.message(
      'Completed',
      name: 'common_completed',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get common_notes {
    return Intl.message(
      'Notes',
      name: 'common_notes',
      desc: '',
      args: [],
    );
  }

  /// `Before`
  String get common_before {
    return Intl.message(
      'Before',
      name: 'common_before',
      desc: '',
      args: [],
    );
  }

  /// `After`
  String get common_after {
    return Intl.message(
      'After',
      name: 'common_after',
      desc: '',
      args: [],
    );
  }

  /// `Job Description:`
  String get common_job_description {
    return Intl.message(
      'Job Description:',
      name: 'common_job_description',
      desc: '',
      args: [],
    );
  }

  /// `Requested Date:`
  String get common_requested_date {
    return Intl.message(
      'Requested Date:',
      name: 'common_requested_date',
      desc: '',
      args: [],
    );
  }

  /// `Not Added`
  String get common_not_added {
    return Intl.message(
      'Not Added',
      name: 'common_not_added',
      desc: '',
      args: [],
    );
  }

  /// `None`
  String get common_none {
    return Intl.message(
      'None',
      name: 'common_none',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get common_add {
    return Intl.message(
      'Add',
      name: 'common_add',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get common_call {
    return Intl.message(
      'Call',
      name: 'common_call',
      desc: '',
      args: [],
    );
  }

  /// `N/A`
  String get common_na {
    return Intl.message(
      'N/A',
      name: 'common_na',
      desc: '',
      args: [],
    );
  }

  /// `#`
  String get common_hash_prefix {
    return Intl.message(
      '#',
      name: 'common_hash_prefix',
      desc: '',
      args: [],
    );
  }

  /// `-`
  String get common_dash {
    return Intl.message(
      '-',
      name: 'common_dash',
      desc: '',
      args: [],
    );
  }

  /// `Upload`
  String get common_upload {
    return Intl.message(
      'Upload',
      name: 'common_upload',
      desc: '',
      args: [],
    );
  }

  /// `No file selected`
  String get common_no_file_selected {
    return Intl.message(
      'No file selected',
      name: 'common_no_file_selected',
      desc: '',
      args: [],
    );
  }

  /// `Explore`
  String get nav_explore {
    return Intl.message(
      'Explore',
      name: 'nav_explore',
      desc: '',
      args: [],
    );
  }

  /// `Jobs`
  String get nav_jobs {
    return Intl.message(
      'Jobs',
      name: 'nav_jobs',
      desc: '',
      args: [],
    );
  }

  /// `Quotation`
  String get nav_quotation {
    return Intl.message(
      'Quotation',
      name: 'nav_quotation',
      desc: '',
      args: [],
    );
  }

  /// `Ongoing`
  String get dashboard_ongoing {
    return Intl.message(
      'Ongoing',
      name: 'dashboard_ongoing',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get dashboard_completed {
    return Intl.message(
      'Completed',
      name: 'dashboard_completed',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'es'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<AppLocalizations> load(Locale locale) => AppLocalizations.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
