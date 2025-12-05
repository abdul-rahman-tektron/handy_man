import 'dart:convert';
import 'package:handy_man/core/base/base_notifier.dart';
import 'package:handy_man/core/model/customer/explore/service_detail_request.dart';
import 'package:handy_man/core/model/customer/explore/service_detail_response.dart';
import 'package:handy_man/core/remote/services/customer/customer_explore_repository.dart';
import 'package:handy_man/res/images.dart';
import 'package:handy_man/utils/helpers/toast_helper.dart';
import 'package:flutter/material.dart';

class ServiceDetailsNotifier extends BaseChangeNotifier {
  // Input
  final int? serviceId;
  final int? vendorId;

  // API model
  ServiceDetailData? serviceDetail;

  // UI flags/state
  bool _isLoading = true;
  bool _showFullDescription = false;
  int currentPage = 0;

  // Selections (chips)
  String? selectedServiceType;
  String? selectedSubCategory;

  // Content
  String? _description;
  final double _rating = 4.2;

  // Constructor
  ServiceDetailsNotifier({
    this.serviceId,
    this.vendorId,
  }) {
    runWithLoadingVoid(() => initializeData());
  }

  // ====== Public getters ======
  bool get isLoading => _isLoading;
  bool get showFullDescription => _showFullDescription;
  String? get description => _description;
  double get rating => _rating;

  // ====== Lifecycle / Data ======
  Future<void> initializeData() async {
    await loadUserData();
    await apiServiceDetails();
  }

  Future<void> apiServiceDetails() async {
    try {
      final result = await CustomerExploreRepository.instance.apiServiceDetails(
        ServiceDetailRequest(
          vendorId: vendorId ?? 0,
          serviceId: serviceId ?? 0,
        ),
      );

      if (result is ServiceDetailResponse) {
        serviceDetail = result.data;

        // Prefer vendor-specific description if present
        final hasVendor = (serviceDetail?.vendors?.isNotEmpty ?? false);
        description = hasVendor ? (serviceDetail!.vendors!.first.description ?? "") : "";
      }
    } catch (e) {
      debugPrint("apiServiceDetails error: $e");
      ToastHelper.showError('An error occurred. Please try again.');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ====== Local meta registry (fallback when API doesn’t provide details) ======

  // Normalize helper
  String _norm(String? s) => (s ?? '').toLowerCase().trim();

  LocalServiceMeta get _meta {
    // Try service name
    final primaryKey = _norm(serviceDetail?.serviceName);
    if (_localByServiceName.containsKey(primaryKey)) {
      return _localByServiceName[primaryKey]!;
    }

    // Try vendor service name (first vendor)
    final vendorName = (serviceDetail?.vendors?.isNotEmpty ?? false)
        ? serviceDetail!.vendors!.first.serviceName
        : null;
    final vendorKey = _norm(vendorName);
    if (_localByServiceName.containsKey(vendorKey)) {
      return _localByServiceName[vendorKey]!;
    }

    // Last resort heuristic: infer by tokens in service name
    final inferred = _inferMetaFromName(primaryKey.isEmpty ? vendorKey : primaryKey);
    return inferred ?? const LocalServiceMeta();
  }

  // Local database (you can extend this as you add services)
  final Map<String, LocalServiceMeta> _localByServiceName = {
    'ac repair': LocalServiceMeta(
      types: ['Diagnosis', 'Maintenance', 'Repairs'],
      subCategories: {
        'Diagnosis': ['Battery Testing', 'Check Engine Light', 'Noise Diagnosis', 'General'],
        'Maintenance': ['Oil Change', 'Filters', 'Fluids', 'Wheel Alignment'],
        'Repairs': ['Compressor', 'Gas Refill', 'Thermostat', 'Fan Motor'],
      },
      gallery: const [
        AssetImage(AppImages.acRepair),
      ],
      faqs: const [
        FaqItem('How long does diagnosis take?', 'Usually 30–45 minutes.'),
        FaqItem('Is the visit fee charged?', 'Visit is free if you proceed with the job.'),
      ],
    ),
    'plumbers': LocalServiceMeta(
      types: ['Leak', 'Installation', 'Blockage', 'Heater'],
      subCategories: {
        'Leak': ['Kitchen Sink', 'Bathroom', 'Outdoor', 'Ceiling'],
        'Installation': ['Faucet', 'Toilet', 'Water Line'],
        'Blockage': ['Sink', 'Shower', 'Main Line'],
        'Heater': ['Thermostat', 'Element', 'Tank'],
      },
      gallery: const [],
      faqs: const [
        FaqItem('Do you provide emergency service?', 'Yes, 24/7 with priority fees.'),
      ],
    ),
    'carpentry': LocalServiceMeta(
      types: [
        'Furniture Repair',
        'Custom Furniture',
        'Door & Window Work',
        'Wood Polishing'
      ],
      subCategories: {
        'Furniture Repair': [
          'Chair Repair',
          'Table Repair',
          'Cabinet Hinges Fixing',
          'Drawer Adjustment',
          'Squeaky Joint Fix'
        ],
        'Custom Furniture': [
          'Shelves & Racks',
          'TV Units',
          'Wardrobes',
          'Study Tables',
          'Bed Frames'
        ],
        'Door & Window Work': [
          'Door Fitting & Alignment',
          'Lock Installation',
          'Handle Replacement',
          'Window Frame Repair'
        ],
        'Wood Polishing': [
          'Matt Finish',
          'Glossy Finish',
          'Stain Removal & Refinishing'
        ],
      },
      gallery: const [
        AssetImage(AppImages.carpentry),
        AssetImage(AppImages.carpentry),
        AssetImage(AppImages.carpentry),
        AssetImage(AppImages.carpentry),
        AssetImage(AppImages.carpentry),
        AssetImage(AppImages.carpentry),
        AssetImage(AppImages.carpentry),
      ],
      faqs: const [
        FaqItem('Do you provide on-site furniture repair?', 'Yes, most repairs are done at your location.'),
        FaqItem('Do you customize furniture designs?', 'Yes, we offer bespoke furniture making based on your design.'),
        FaqItem('How long does polishing take?', 'Usually between 4–8 hours depending on the surface size.'),
      ],
    ),
  };

  // Heuristic fallback when no exact local key is found
  LocalServiceMeta? _inferMetaFromName(String key) {
    final s = key.toLowerCase();
    if (s.contains('ac') || s.contains('air')) {
      return _localByServiceName['ac repair'];
    }
    if (s.contains('plumb')) {
      return _localByServiceName['plumbers'];
    }
    return null;
  }

  // ====== Public UI data (use local meta; easy to swap to API later) ======
  List<String> get serviceTypes {
    final ls = _meta.types;
    if (ls.isNotEmpty) return ls;

    // Minimal heuristic as final fallback
    final name = _norm(serviceDetail?.serviceName);
    if (name.contains('ac') || name.contains('air')) {
      return const ['Diagnosis', 'Maintenance', 'Repairs'];
    }
    if (name.contains('plumb')) {
      return const ['Leak', 'Installation', 'Blockage', 'Heater'];
    }
    return const ['General'];
  }

  List<String> subCategoriesFor(String? type) {
    if (type == null || type.isEmpty) return const [];
    final subs = _meta.subCategories[type];
    if (subs != null && subs.isNotEmpty) return subs;

    // Heuristic fallbacks
    switch (type.toLowerCase()) {
      case 'diagnosis':
        return const ['Battery Testing', 'Check Engine Light', 'Noise Diagnosis', 'General'];
      case 'maintenance':
        return const ['Oil Change', 'Filters', 'Fluids', 'Wheel Alignment'];
      case 'repairs':
        return const ['Engine', 'Brakes', 'Electrical', 'AC', 'Suspension'];
      case 'leak':
        return const ['Kitchen Sink', 'Bathroom', 'Outdoor', 'Ceiling'];
      default:
        return const ['Standard'];
    }
  }

  List<ImageProvider> get galleryImages => _meta.gallery;
  List<FaqItem> get faqs => _meta.faqs;

  // ====== Actions / Mutators ======
  void toggleDescription() {
    _showFullDescription = !_showFullDescription;
    notifyListeners();
  }

  void selectServiceType(String type) {
    selectedServiceType = type;
    selectedSubCategory = null; // reset sub when type changes
    notifyListeners();
  }

  void selectSubCategory(String sub) {
    selectedSubCategory = sub;
    notifyListeners();
  }

  Map<String, String?> get selectedPath => {
    'service': serviceDetail?.serviceName,
    'type': selectedServiceType,
    'subCategory': selectedSubCategory,
  };

  ImageProvider safeBase64(String? b64, ImageProvider fallback) {
    if (b64 == null || b64.isEmpty) return fallback;
    try {
      return MemoryImage(base64Decode(b64));
    } catch (_) {
      return fallback;
    }
  }

  // Keep notify on set for description so UI updates
  set description(String? value) {
    if (_description != value) {
      _description = value;
      notifyListeners();
    }
  }
}

// ====== Small local meta models ======
class FaqItem {
  final String question;
  final String answer;
  const FaqItem(this.question, this.answer);
}

class LocalServiceMeta {
  final List<String> types;
  final Map<String, List<String>> subCategories;
  final List<ImageProvider> gallery;
  final List<FaqItem> faqs;

  const LocalServiceMeta({
    this.types = const [],
    this.subCategories = const {},
    this.gallery = const [],
    this.faqs = const [],
  });
}