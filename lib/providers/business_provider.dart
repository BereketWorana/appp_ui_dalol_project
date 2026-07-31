import 'package:flutter_riverpod/flutter_riverpod.dart';

/// KYC Document status enum
enum DocUploadStatus { pending, done }

class BusinessKycState {
  final String tinNumber;
  final DocUploadStatus regCertStatus;
  final String regCertFileName;
  final DocUploadStatus tinCertStatus;
  final String tinCertFileName;
  final bool isSubmitted;

  const BusinessKycState({
    this.tinNumber = '0012345678',
    this.regCertStatus = DocUploadStatus.done,
    this.regCertFileName = 'registration_cert.pdf',
    this.tinCertStatus = DocUploadStatus.pending,
    this.tinCertFileName = 'tin_certificate.pdf',
    this.isSubmitted = false,
  });

  bool get canSubmit =>
      regCertStatus == DocUploadStatus.done &&
      tinCertStatus == DocUploadStatus.done &&
      tinNumber.trim().isNotEmpty;

  BusinessKycState copyWith({
    String? tinNumber,
    DocUploadStatus? regCertStatus,
    String? regCertFileName,
    DocUploadStatus? tinCertStatus,
    String? tinCertFileName,
    bool? isSubmitted,
  }) {
    return BusinessKycState(
      tinNumber: tinNumber ?? this.tinNumber,
      regCertStatus: regCertStatus ?? this.regCertStatus,
      regCertFileName: regCertFileName ?? this.regCertFileName,
      tinCertStatus: tinCertStatus ?? this.tinCertStatus,
      tinCertFileName: tinCertFileName ?? this.tinCertFileName,
      isSubmitted: isSubmitted ?? this.isSubmitted,
    );
  }
}

class BusinessKycNotifier extends StateNotifier<BusinessKycState> {
  BusinessKycNotifier() : super(const BusinessKycState());

  void setTinNumber(String val) => state = state.copyWith(tinNumber: val);

  void toggleTinCertUpload() {
    if (state.tinCertStatus == DocUploadStatus.pending) {
      state = state.copyWith(
        tinCertStatus: DocUploadStatus.done,
        tinCertFileName: 'tin_certificate.pdf',
      );
    } else {
      state = state.copyWith(tinCertStatus: DocUploadStatus.pending);
    }
  }

  void submit() {
    if (state.canSubmit) {
      state = state.copyWith(isSubmitted: true);
    }
  }
}

final businessKycProvider =
    StateNotifierProvider<BusinessKycNotifier, BusinessKycState>((ref) {
  return BusinessKycNotifier();
});

/// Business Opening Hour Item
class OpeningHour {
  final String dayRange;
  final String timeRange;
  final bool isOpen;

  const OpeningHour({
    required this.dayRange,
    required this.timeRange,
    this.isOpen = true,
  });

  OpeningHour copyWith({bool? isOpen}) {
    return OpeningHour(
      dayRange: dayRange,
      timeRange: timeRange,
      isOpen: isOpen ?? this.isOpen,
    );
  }
}

class BusinessProfileState {
  final String businessName;
  final String category; // 'Hotel', 'Restaurant', 'Cafe', 'Events', 'Tours'
  final String description;
  final String location;
  final List<OpeningHour> openingHours;
  final String? coverImagePath;
  final String? logoImagePath;

  const BusinessProfileState({
    this.businessName = 'Lucy Hotel Lalibela',
    this.category = 'Hotel',
    this.description =
        'A boutique hotel steps from the rock-hewn churches, with rooftop views over the escarpment and traditional Ethiopian breakfast included.',
    this.location = 'Lalibela, Amhara Region',
    this.openingHours = const [
      OpeningHour(dayRange: 'Mon–Fri', timeRange: '6:00 AM – 10:00 PM', isOpen: true),
      OpeningHour(dayRange: 'Sat–Sun', timeRange: '7:00 AM – 11:00 PM', isOpen: true),
    ],
    this.coverImagePath,
    this.logoImagePath,
  });

  BusinessProfileState copyWith({
    String? businessName,
    String? category,
    String? description,
    String? location,
    List<OpeningHour>? openingHours,
    String? coverImagePath,
    String? logoImagePath,
  }) {
    return BusinessProfileState(
      businessName: businessName ?? this.businessName,
      category: category ?? this.category,
      description: description ?? this.description,
      location: location ?? this.location,
      openingHours: openingHours ?? this.openingHours,
      coverImagePath: coverImagePath ?? this.coverImagePath,
      logoImagePath: logoImagePath ?? this.logoImagePath,
    );
  }
}

class BusinessProfileNotifier extends StateNotifier<BusinessProfileState> {
  BusinessProfileNotifier() : super(const BusinessProfileState());

  void setBusinessName(String val) => state = state.copyWith(businessName: val);
  void setCategory(String val) => state = state.copyWith(category: val);
  void setDescription(String val) => state = state.copyWith(description: val);
  void setLocation(String val) => state = state.copyWith(location: val);

  void toggleOpeningHour(int index) {
    final list = List<OpeningHour>.from(state.openingHours);
    list[index] = list[index].copyWith(isOpen: !list[index].isOpen);
    state = state.copyWith(openingHours: list);
  }
}

final businessProfileProvider =
    StateNotifierProvider<BusinessProfileNotifier, BusinessProfileState>((ref) {
  return BusinessProfileNotifier();
});
