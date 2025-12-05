class ContactInfo {
  final String fullName;
  final String phoneNumber;

  ContactInfo({required this.fullName, required this.phoneNumber});

  bool get isValid {
    return fullName.trim().isNotEmpty && phoneNumber.trim().isNotEmpty;
  }

  ContactInfo copyWith({String? fullName, String? phoneNumber}) {
    return ContactInfo(
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}
