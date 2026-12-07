import 'package:flutter/material.dart';
import 'package:nile_pocket/features/sos/personal_contact.dart';
import 'package:nile_pocket/core/widgets/sheet_frame.dart';

/// Returns the new/edited contact, or null if the sheet was closed.
Future<PersonalContact?> showContactSheet(
  BuildContext context, {
  PersonalContact? existing,
}) {
  return showModalBottomSheet<PersonalContact>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ContactForm(existing: existing),
  );
}

class _ContactForm extends StatefulWidget {
  const _ContactForm({this.existing});

  final PersonalContact? existing;

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _value = TextEditingController(text: widget.existing?.value);
  late final _description = TextEditingController(
    text: widget.existing?.description,
  );
  late ContactType _type = widget.existing?.type ?? ContactType.phone;

  @override
  void dispose() {
    _name.dispose();
    _value.dispose();
    _description.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  String? _validateValue(String? v) {
    final missing = _required(v);
    if (missing != null) return missing;
    if (_type.isPhone && v!.replaceAll(RegExp(r'\D'), '').length < 3) {
      return 'Enter a valid number';
    }
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      PersonalContact(
        id:
            widget.existing?.id ??
            DateTime.now().microsecondsSinceEpoch.toString(),
        name: _name.text.trim(),
        type: _type,
        value: _value.text.trim(),
        description: _description.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SheetFrame(
        title: widget.existing == null ? 'Add contact' : 'Edit contact',
        children: [
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Name',
              hintText: 'e.g. Ahmed, tour guide',
            ),
            validator: _required,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in ContactType.values)
                ChoiceChip(
                  showCheckmark: false,
                  avatar: Icon(t.icon, size: 18),
                  label: Text(t.label),
                  selected: t == _type,
                  onSelected: (_) => setState(() => _type = t),
                ),
            ],
          ),
          TextFormField(
            controller: _value,
            keyboardType: _type.isPhone
                ? TextInputType.phone
                : TextInputType.text,
            decoration: InputDecoration(
              labelText: _type.label,
              hintText: _type.valueHint,
            ),
            validator: _validateValue,
          ),
          TextFormField(
            controller: _description,
            minLines: 1,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Description (optional)',
              hintText: 'e.g. Speaks English, available after 6 pm',
            ),
          ),
          FilledButton(onPressed: _save, child: const Text('Save')),
        ],
      ),
    );
  }
}
