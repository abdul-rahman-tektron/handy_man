import 'dart:io';
import 'package:handy_man/core/base/base_notifier.dart';
import 'package:handy_man/core/model/common/dropdown/priority_dropdown_response.dart';
import 'package:handy_man/core/model/common/dropdown/service_dropdown_response.dart';
import 'package:handy_man/core/model/common/error/common_response.dart';
import 'package:handy_man/core/model/customer/job/job_status_tracking/update_job_status_request.dart';
import 'package:handy_man/core/model/customer/job/new_job_request.dart';
import 'package:handy_man/core/remote/services/common_repository.dart';
import 'package:handy_man/core/remote/services/customer/customer_jobs_repository.dart';
import 'package:handy_man/utils/extensions.dart';
import 'package:handy_man/utils/helpers/common_utils.dart';
import 'package:handy_man/utils/helpers/file_upload_helper.dart';
import 'package:handy_man/utils/helpers/toast_helper.dart';
import 'package:handy_man/utils/router/routes.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class NewJobNotifier extends BaseChangeNotifier {
  final formKey = GlobalKey<FormState>();

  int? vendorId;
  String? vendorName;
  String? serviceName;

  // Controllers
  final remarksController = TextEditingController();
  final serviceController = TextEditingController();
  final priorityController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final expectedDateController = TextEditingController();

  // Fields
  String? _selectedService;
  String? _selectedServiceId;
  String? _selectedPriority;
  String? _selectedPriorityId;
  DateTime? _expectedDateTime;
  File? _uploadedFile;
  String? _uploadedFileName;

  bool siteVisitOption = false;

  // Dropdown data
  List<ServiceDropdownData> serviceDropdownData = [];

  final List<PriorityDropdownData> priorityDropdownData = [
    PriorityDropdownData(priorityId: 1, name: 'Low'),
    PriorityDropdownData(priorityId: 2, name: 'Medium'),
    PriorityDropdownData(priorityId: 3, name: 'High'),
    PriorityDropdownData(priorityId: 4, name: 'Emergency'),
  ];

  // ---------- NEW: UI state moved here ----------
  int step = 0; // 0: Category, 1: Work Type, 2: Details

  String? chosenCategory;
  String? chosenWorkType;
  String? chosenSubWorkType;

  // Chips taxonomy (can be pulled from backend later)
  static const List<String> kCategories = [
    "Appliance Repair",
    "Auto Repair",
    "Carpentry",
    "Contractors",
    "Electricians",
    "Handyman",
    "Heating & Airconditioning",
    "Home Cleaning",
    "Landscaping",
    "Movers",
    "Painters",
    "Plumbers",
    "Pest Control",
    "Pet Grooming",
    "Roofers",
    "Security & CCTV",
    "Tree Services",
  ];

  final Map<String, IconData> kCategoryIcons = {
    "Appliance Repair": LucideIcons.wrench,
    "Auto Repair": LucideIcons.car,
    "Carpentry": LucideIcons.hammer,
    "Contractors": LucideIcons.hardHat,        // alt: LucideIcons.briefcase
    "Electricians": LucideIcons.plug,
    "Handyman": LucideIcons.toolCase,
    "Heating & Airconditioning": LucideIcons.wind,  // alt: LucideIcons.thermometer
    "Home Cleaning": LucideIcons.brush,
    "Landscaping": LucideIcons.leaf,
    "Movers": LucideIcons.truck,
    "Painters": LucideIcons.paintbrush,
    "Plumbers": LucideIcons.pipette,              // alt: LucideIcons.droplet
    "Pest Control": LucideIcons.bug,
    "Pet Grooming": LucideIcons.pawPrint,
    "Roofers": LucideIcons.house,
    "Security & CCTV": LucideIcons.camera,
    "Tree Services": LucideIcons.treePine,
  };

  final Map<String, List<String>> workTypeMap = const {
    "Auto Repair": ["Diagnosis", "Maintenance", "Repairs"],
    "Appliance Repair": ["Washing Machine", "Refrigerator", "Cooking Range", "Dishwasher"],
    "Electricians": ["Wiring", "Power Socket", "Lighting", "Short Circuit"],
    "Plumbers": ["Leak Fix", "Clog Removal", "Fixture Install", "Water Heater"],
    "Home Cleaning": ["General Cleaning", "Deep Cleaning", "Move-in/out", "Sofa/Carpet"],
  };

  final Map<String, List<String>> autoRepairDetails = const {
    "Diagnosis": ["Battery Testing", "Check Engine Light", "General Diagnosis", "Noise Diagnosis"],
    "Maintenance": ["Fluids & Filters", "Fuel System Cleaning", "Oil Change", "Wheel Alignment"],
    "Repairs": [
      "Engine",
      "Brakes",
      "Battery & Electric",
      "Airconditioning",
      "Steering & Suspension",
      "Transmission",
      "Exhaust System",
      "Wheels & Tires",
      "Windows",
      "Lights",
    ],
  };
  // ---------- end NEW ----------

  NewJobNotifier(this.vendorId, this.vendorName, this.serviceName) {
    initApi();
  }

  initApi() async {
    await loadUserData();
    await apiServiceDropdown();
    mobileNumberController.text = userData?.mobile ?? "Test";

    // If serviceName is preset (navigated from previous screen), jump to Details.
    if (serviceName != null && serviceName!.trim().isNotEmpty) {
      final match = serviceDropdownData.firstWhere(
            (e) => (e.serviceName ?? "").toLowerCase().trim() == serviceName!.toLowerCase().trim(),
        orElse: () => ServiceDropdownData(serviceId: 0, serviceName: serviceName),
      );
      setCategory(match);
      serviceController.text = match.serviceName ?? serviceName!;
      step = 2;
      notifyListeners();
    }
  }

  // Methods
  void setCategory(ServiceDropdownData? value) {
    selectedService = value?.serviceName ?? "";
    selectedServiceId = value?.serviceId.toString() ?? "";
    notifyListeners();
  }

  void setPriority(PriorityDropdownData? value) {
    selectedPriority = value?.name ?? "";
    selectedPriorityId = value?.priorityId.toString() ?? "";
    notifyListeners();
  }

  Future<void> pickExpectedDateTime(BuildContext context) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );

    if (date != null) {
      final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(now));
      if (time != null) {
        final selected = DateTime(date.year, date.month, date.day, time.hour, time.minute);
        expectedDateTime = selected;
        expectedDateController.text = DateFormat('dd/MM/yyyy hh:mm a').format(selected);
        notifyListeners();
      }
    }
  }

  void setSiteVisitOption(bool value) {
    siteVisitOption = value;
    notifyListeners();
  }

  // ---------- NEW: chip interactions + step navigation ----------
  void selectCategory(String category) {
    chosenCategory = category;
    chosenWorkType = null;
    chosenSubWorkType = null;
    step = 1;
    notifyListeners();
  }

  void selectWorkType(String workType) {
    chosenWorkType = workType;
    chosenSubWorkType = null;
    notifyListeners();
  }

  void selectSubWorkType(String sub) {
    chosenSubWorkType = sub;
    notifyListeners();
  }

  void backStep() {
    if (step > 0) {
      step -= 1;
      notifyListeners();
    }
  }

  bool tryMapSelectionAndNext(BuildContext context) {
    // from step 1 → step 2 mapping
    if (step == 0 && chosenCategory == null) return false;

    if (step == 1) {
      // map to service before proceeding
      final ok = _mapChipSelectionToService(context);
      if (!ok) return false;
    }

    if (step < 2) {
      step += 1;
      notifyListeners();
    }
    return true;
  }

  List<String> currentWorkTypes() => workTypeMap[chosenCategory] ?? const ["General"];

  List<String> currentSubWorkTypes() =>
      autoRepairDetails[chosenWorkType] ?? const <String>["General"];

  String composedServiceName() {
    final parts = <String>[];
    if (chosenCategory != null) parts.add(chosenCategory!);
    if (chosenWorkType != null) parts.add(chosenWorkType!);
    if (chosenSubWorkType != null) parts.add(chosenSubWorkType!);
    return parts.join(" - ");
  }

  bool _mapChipSelectionToService(BuildContext context) {
    final all = serviceDropdownData;
    if (all.isEmpty) return false;

    final candidates = <String>[
      composedServiceName(),
      if (chosenSubWorkType != null) chosenSubWorkType!,
      if (chosenWorkType != null) chosenWorkType!,
      if (chosenCategory != null) chosenCategory!,
    ].where((s) => s.trim().isNotEmpty).toList();

    ServiceDropdownData? match;

    // 1) exact
    for (final cand in candidates) {
      match = all.firstWhere(
            (e) => (e.serviceName ?? "").toLowerCase().trim() == cand.toLowerCase().trim(),
        orElse: () => ServiceDropdownData(serviceId: 0),
      );
      if ((match.serviceId ?? 0) != 0) break;
      match = null;
    }

    // 2) contains
    if (match == null) {
      for (final cand in candidates) {
        final lc = cand.toLowerCase();
        final found = all.firstWhere(
              (e) => (e.serviceName ?? "").toLowerCase().contains(lc),
          orElse: () => ServiceDropdownData(serviceId: 0),
        );
        if ((found.serviceId ?? 0) != 0) {
          match = found;
          break;
        }
      }
    }

    // 3) category keyword
    if (match == null && chosenCategory != null) {
      final token = chosenCategory!.split(' ').first;
      final found = all.firstWhere(
            (e) => (e.serviceName ?? "").toLowerCase().contains(token.toLowerCase()),
        orElse: () => ServiceDropdownData(serviceId: 0),
      );
      if ((found.serviceId ?? 0) != 0) match = found;
    }

    if (match != null) {
      setCategory(match);
      serviceController.text = match.serviceName ?? composedServiceName();
      return true;
    }

    ToastHelper.showInfo("Selected category/work not available. Please pick a different combination.");
    return false;
  }
  // ---------- end NEW ----------

  Future<void> submitServiceRequest(BuildContext context) async {
    try {
      if (!formKey.currentState!.validate()) return;
      await apiCreateJob(context);
    } catch (e, stackTrace) {
      ToastHelper.showError('An error occurred. Please try again.');
      debugPrint('$e\n$stackTrace');
      notifyListeners();
    }
  }

  Future<void> apiServiceDropdown() async {
    try {
      final result = await CommonRepository.instance.apiServiceDropdown();
      if (result is List<ServiceDropdownData>) {
        serviceDropdownData = result;
        if (serviceName != null && serviceName!.isNotEmpty) {
          final matchedService = serviceDropdownData.firstWhere(
                (service) => service.serviceName == serviceName,
            orElse: () => serviceDropdownData.first,
          );
          setCategory(matchedService);
          serviceController.text = matchedService.serviceName ?? "";
        }
        notifyListeners();
      } else {
        debugPrint("Unexpected result type from apiServiceDropdown");
      }
    } catch (e) {
      debugPrint("Error in apiServiceDropdown: $e");
    }
  }

  Future<void> apiCreateJob(BuildContext context) async {
    try {
      // Media (optional)
      List<JobMediaList> mediaList = [];
      if (uploadedFile != null) {
        mediaList.add(
          JobMediaList(
            type: "P",
            fileContent: await uploadedFile!.toBase64(),
            photoVideoType: "P",
            customerId: userData?.customerId ?? 0,
            jobId: 0,
            from: "C",
            identity: 0,
            inRefUID: 0,
            uid: 0,
            vendorId: 0,
          ),
        );
      }

      final request = CreateJobRequest(
        customerId: userData?.customerId ?? 0,
        jobId: int.parse(selectedServiceId ?? "0"),
        serviceId: int.parse(selectedServiceId ?? "0"),
        expectedDate: expectedDateController.text.toDateTimeFromDdMmYyyy(),
        contactNumber: mobileNumberController.text,
        priority: selectedPriority,
        remarks: remarksController.text,
        status: "Pending",
        createdBy: "Sana",
        active: true,
        siteVisitRequired: siteVisitOption,
        mediaList: mediaList,
      );

      final result = await CustomerJobsRepository.instance.apiNewJob(request);
      await _handleCreatedJobSuccess(result, context);
    } catch (e) {
      ToastHelper.showError('An error occurred. Please try again.');
      notifyListeners();
    }
  }

  Future<void> _handleCreatedJobSuccess(dynamic result, BuildContext context) async {
    final resultData = result as CommonResponse;
    await apiUpdateJobStatus(context, AppStatus.jobInitiated.id, resultData.data);

    Navigator.pushNamed(
      context,
      AppRoutes.topVendors,
      arguments: {
        'jobId': resultData.data,
        'serviceId': int.parse(selectedServiceId ?? "0"),
        'vendorId': vendorId,
        'vendorName': vendorName,
      },
    );
  }

  Future<void> apiUpdateJobStatus(BuildContext context, int? statusId, int? jobId) async {
    if (statusId == null) return;
    try {
      notifyListeners();
      final parsed = await CommonRepository.instance.apiUpdateJobStatus(
        UpdateJobStatusRequest(
          jobId: jobId ?? 0,
          statusId: statusId,
          vendorId: vendorId,
          createdBy: userData?.name ?? "",
        ),
      );
      if (parsed is CommonResponse && parsed.success == true) {}
    } catch (e, stackTrace) {
      debugPrint("❌ Error updating job status: $e\n$stackTrace");
    } finally {
      notifyListeners();
    }
  }

  Future<void> pickImageOrVideo() async {
    final file = await FileUploadHelper.pickImageOrVideo();
    if (file != null) {
      uploadedFile = file;
      uploadedFileName = file.path.split('/').last;
    } else {
      uploadedFile = null;
      uploadedFileName = null;
    }
  }

  // Cleanup
  @override
  void dispose() {
    remarksController.dispose();
    mobileNumberController.dispose();
    expectedDateController.dispose();
    super.dispose();
  }

  // Getters & setters (notify on change)
  String? get selectedService => _selectedService;
  set selectedService(String? value) { if (_selectedService != value) { _selectedService = value; notifyListeners(); } }

  String? get selectedServiceId => _selectedServiceId;
  set selectedServiceId(String? value) { if (_selectedServiceId != value) { _selectedServiceId = value; notifyListeners(); } }

  String? get selectedPriority => _selectedPriority;
  set selectedPriority(String? value) { if (_selectedPriority != value) { _selectedPriority = value; notifyListeners(); } }

  String? get selectedPriorityId => _selectedPriorityId;
  set selectedPriorityId(String? value) { if (_selectedPriorityId != value) { _selectedPriorityId = value; notifyListeners(); } }

  DateTime? get expectedDateTime => _expectedDateTime;
  set expectedDateTime(DateTime? value) { if (_expectedDateTime != value) { _expectedDateTime = value; notifyListeners(); } }

  File? get uploadedFile => _uploadedFile;
  set uploadedFile(File? value) { if (_uploadedFile != value) { _uploadedFile = value; notifyListeners(); } }

  String? get uploadedFileName => _uploadedFileName;
  set uploadedFileName(String? value) { if (_uploadedFileName != value) { _uploadedFileName = value; notifyListeners(); } }
}