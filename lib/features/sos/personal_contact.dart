import 'package:flutter/material.dart';
import 'package:nile_pocket/core/utils/launch_helpers.dart';

enum ContactType {
  phone('Phone', Icons.call),
  whatsapp('WhatsApp', Icons.chat),
  instagram('Instagram', Icons.camera_alt_outlined),
  facebook('Facebook', Icons.facebook),
  other('Other', Icons.alternate_email);

  const ContactType(this.label, this.icon);

  final String label;
  final IconData icon;

  bool get isPhone => this == phone || this == whatsapp;

  String get valueHint => switch (this) {
        ContactType.phone || ContactType.whatsapp =>
          'With country code, e.g. +20 100 123 4567',
        ContactType.instagram || ContactType.facebook => 'Username',
        ContactType.other => 'Username or link',
      };
}

class PersonalContact {
  const PersonalContact({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
    this.description = '',
  });

  final String id;
  final String name;
  final ContactType type;

  /// Phone number, username or link, depending on [type].
  final String value;
  final String description;

  /// Where a tap should go. null means "just copy the value".
  Uri? get launchUri {
    final v = value.trim();
    final handle = v.startsWith('@') ? v.substring(1) : v;
    return switch (type) {
      ContactType.phone => phoneUri(v),
      ContactType.whatsapp =>
        Uri.https('wa.me', '/${v.replaceAll(RegExp(r'[^0-9]'), '')}'),
      ContactType.instagram => Uri.https('instagram.com', '/$handle'),
      ContactType.facebook => Uri.https('facebook.com', '/$handle'),
      ContactType.other => v.startsWith('http') ? Uri.tryParse(v) : null,
    };
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'type': type.name,
        'value': value,
        'description': description,
      };

  factory PersonalContact.fromJson(Map<String, dynamic> json) => PersonalContact(
        id: json['id'] as String,
        name: json['name'] as String,
        type: ContactType.values.asNameMap()[json['type']] ?? ContactType.other,
        value: json['value'] as String,
        description: json['description'] as String? ?? '',
      );
}