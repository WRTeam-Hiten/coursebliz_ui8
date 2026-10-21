import 'package:flutter/foundation.dart';

@immutable
class BillingInfo {
  const BillingInfo({
    required this.name,
    required this.address,
    required this.mobileNumber,
    required this.country,
  });

  final String name;
  final String address;
  final String mobileNumber;
  final String country;

  BillingInfo copyWith({
    String? name,
    String? address,
    String? mobileNumber,
    String? country,
  }) => BillingInfo(
    name: name ?? this.name,
    address: address ?? this.address,
    mobileNumber: mobileNumber ?? this.mobileNumber,
    country: country ?? this.country,
  );

  @override
  bool operator ==(Object other) =>
      other is BillingInfo &&
      other.name == name &&
      other.address == address &&
      other.mobileNumber == mobileNumber &&
      other.country == country;

  @override
  int get hashCode => Object.hash(name, address, mobileNumber, country);
}
