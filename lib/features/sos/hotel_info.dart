class HotelInfo {
  const HotelInfo({
    this.name = '',
    this.phone = '',
    this.address = '',
    this.addressArabic = '',
    this.room = '',
    this.notes = '',
  });

  static const empty = HotelInfo();

  final String name;
  final String phone;
  final String address;

  /// To show taxi drivers.
  final String addressArabic;
  final String room;

  /// Check-out time, Wi-Fi password, booking number...
  final String notes;

  bool get isEmpty => [name, phone, address, addressArabic, room, notes]
      .every((f) => f.trim().isEmpty);

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'address': address,
        'addressArabic': addressArabic,
        'room': room,
        'notes': notes,
      };

  factory HotelInfo.fromJson(Map<String, dynamic> json) => HotelInfo(
        name: json['name'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        address: json['address'] as String? ?? '',
        addressArabic: json['addressArabic'] as String? ?? '',
        room: json['room'] as String? ?? '',
        notes: json['notes'] as String? ?? '',
      );
}