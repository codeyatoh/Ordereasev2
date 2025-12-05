class SavedAddress {
  final String id;
  final String label;
  final String name;
  final String phone;
  final String street;
  final String barangay;
  final String city;
  final String province;
  final String? postalCode;
  final bool isDefault;

  SavedAddress({
    required this.id,
    required this.label,
    required this.name,
    required this.phone,
    required this.street,
    required this.barangay,
    required this.city,
    required this.province,
    this.postalCode,
    this.isDefault = false,
  });

  SavedAddress copyWith({
    String? id,
    String? label,
    String? name,
    String? phone,
    String? street,
    String? barangay,
    String? city,
    String? province,
    String? postalCode,
    bool? isDefault,
  }) {
    return SavedAddress(
      id: id ?? this.id,
      label: label ?? this.label,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      street: street ?? this.street,
      barangay: barangay ?? this.barangay,
      city: city ?? this.city,
      province: province ?? this.province,
      postalCode: postalCode ?? this.postalCode,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}

String getFullAddress(SavedAddress address) {
  return '${address.street}, ${address.barangay}, ${address.city}, ${address.province}${address.postalCode != null ? ' ${address.postalCode}' : ''}';
}

final List<SavedAddress> savedAddresses = [
  SavedAddress(
    id: '1',
    label: 'Home',
    name: 'John Doe',
    phone: '+63 912 345 6789',
    street: '123 Acacia Street',
    barangay: 'Barangay San Antonio',
    city: 'Makati City',
    province: 'Metro Manila',
    postalCode: '1203',
    isDefault: true,
  ),
  SavedAddress(
    id: '2',
    label: 'Office',
    name: 'John Doe',
    phone: '+63 912 345 6789',
    street: 'Unit 405, Tech Tower',
    barangay: 'BGC',
    city: 'Taguig City',
    province: 'Metro Manila',
    postalCode: '1634',
    isDefault: false,
  ),
];

class PickupLocation {
  final String id;
  final String name;
  final String address;
  final String hours;
  final String? distance;

  PickupLocation({
    required this.id,
    required this.name,
    required this.address,
    required this.hours,
    this.distance,
  });
}

final List<PickupLocation> pickupLocations = [
  PickupLocation(
    id: '1',
    name: 'OrderEase Main Branch',
    address: 'G/F Ayala Malls Circuit, Makati City',
    hours: '8:00 AM - 9:00 PM',
    distance: '1.2 km',
  ),
  PickupLocation(
    id: '2',
    name: 'OrderEase BGC',
    address: 'High Street, BGC, Taguig City',
    hours: '7:00 AM - 10:00 PM',
    distance: '3.5 km',
  ),
];
