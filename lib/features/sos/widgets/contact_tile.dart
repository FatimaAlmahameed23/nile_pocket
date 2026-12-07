import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/core/utils/launch_helpers.dart';
import 'package:nile_pocket/features/sos/personal_contact.dart';
import 'package:nile_pocket/features/sos/widgets/sos_card.dart';

enum _MenuAction { copy, edit, delete }

class ContactTile extends StatelessWidget {
  const ContactTile({
    super.key,
    required this.contact,
    required this.onEdit,
    required this.onDelete,
  });

  final PersonalContact contact;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  void _open(BuildContext context) {
    final uri = contact.launchUri;
    if (uri == null) {
      copyText(context, contact.value, label: contact.name);
    } else {
      openUri(context, uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SosCard(
      onTap: () => _open(context),
      padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
      child: Row(
        spacing: 12,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.sand,
            foregroundColor: AppColors.darkBrown,
            child: Icon(contact.type.icon),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.name,
                  style: const TextStyle(
                    color: AppColors.darkBrown,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${contact.type.label} · ${contact.value}',
                  style: const TextStyle(color: AppColors.brown, fontSize: 13),
                ),
                if (contact.description.isNotEmpty)
                  Text(
                    contact.description,
                    style: const TextStyle(
                      color: AppColors.darkBrown,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          PopupMenuButton<_MenuAction>(
            icon: const Icon(Icons.more_vert, color: AppColors.brown),
            onSelected: (action) {
              switch (action) {
                case _MenuAction.copy:
                  copyText(context, contact.value, label: contact.name);
                case _MenuAction.edit:
                  onEdit();
                case _MenuAction.delete:
                  onDelete();
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: _MenuAction.copy, child: Text('Copy')),
              PopupMenuItem(value: _MenuAction.edit, child: Text('Edit')),
              PopupMenuItem(value: _MenuAction.delete, child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}
