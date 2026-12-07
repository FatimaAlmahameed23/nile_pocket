import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/features/sos/personal_contact.dart';
import 'package:nile_pocket/features/sos/sos_controller.dart';
import 'package:nile_pocket/features/sos/widgets/contact_sheet.dart';
import 'package:nile_pocket/features/sos/widgets/contact_tile.dart';
import 'package:nile_pocket/features/sos/widgets/section_title.dart';

class ContactsTab extends StatelessWidget {
  const ContactsTab({super.key, required this.controller});

  final SosController controller;

  Future<void> _addOrEdit(
    BuildContext context, [
    PersonalContact? existing,
  ]) async {
    final result = await showContactSheet(context, existing: existing);
    if (result == null) return;
    await controller.saveContact(result);
  }

  Future<void> _confirmDelete(
    BuildContext context,
    PersonalContact contact,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete contact?'),
        content: Text('"${contact.name}" will be removed from this phone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await controller.deleteContact(contact.id);
  }

  @override
  Widget build(BuildContext context) {
    final contacts = controller.contacts;
    if (contacts.isEmpty) {
      return _EmptyContacts(onAdd: () => _addOrEdit(context));
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        SectionTitle(
          title: 'My contacts',
          subtitle: 'Saved on this phone only',
          action: TextButton.icon(
            onPressed: () => _addOrEdit(context),
            icon: const Icon(Icons.add),
            label: const Text('Add'),
          ),
        ),
        for (final c in contacts)
          ContactTile(
            contact: c,
            onEdit: () => _addOrEdit(context, c),
            onDelete: () => _confirmDelete(context, c),
          ),
      ],
    );
  }
}

class _EmptyContacts extends StatelessWidget {
  const _EmptyContacts({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            const Icon(
              Icons.contacts_outlined,
              size: 56,
              color: AppColors.brown,
            ),
            const Text(
              'No contacts yet',
              style: TextStyle(
                color: AppColors.darkBrown,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Text(
              'Add your tour guide, a friend in Egypt, '
              'or the Jordanian embassy.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.brown),
            ),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Add contact'),
            ),
          ],
        ),
      ),
    );
  }
}
