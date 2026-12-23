
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Bottom sheet that returns true only after the checkbox is ticked
/// and DELETE is typed.
class DeleteAccountSheet extends StatefulWidget {
  const DeleteAccountSheet({super.key});

  static Future<bool> show(BuildContext context) async =>
      await showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true, // lets the sheet move above the keyboard
        useSafeArea: true,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(),
        builder: (_) => const DeleteAccountSheet(),
      ) ??
          false;

  @override
  State<DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends State<DeleteAccountSheet> {
  bool _agreed = false;
  String _typed = '';

  bool get _canDelete => _agreed && _typed.trim() == 'DELETE';

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: EdgeInsets.fromLTRB(
        14, 8, 14, 24 + MediaQuery.viewInsetsOf(context).bottom +
        MediaQuery.paddingOf(context).bottom),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            tooltip: 'Close',
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context, false),
          ),
        ),
        const Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFFFFD6D0),
              child: Icon(Icons.error_outline, color: Colors.red),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text('Delete account permanently?',
                  style: TextStyle(fontSize: 17, color: AppColors.heading)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'All organization data including customers, calls, and recordings will be '
              'permanently deleted and you will be logged out and lose access to this account.',
          style: TextStyle(fontSize: 13, height: 1.5, color: AppColors.subtitle),
        ),
        const SizedBox(height: 14),
        CheckboxListTile(
          value: _agreed,
          onChanged: (v) => setState(() => _agreed = v ?? false),
          controlAffinity: ListTileControlAffinity.leading,
          tileColor: const Color(0xFFFFF8DC),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 6),
          title: const Text("I agree, this action can't be reverted",
              style: TextStyle(fontSize: 13, color: AppColors.subtitle)),
        ),
        const SizedBox(height: 14),
        TextField(
          autocorrect: false,
          textCapitalization: TextCapitalization.characters,
          onChanged: (v) => setState(() => _typed = v),
          decoration: InputDecoration(
            hintText: 'Type DELETE',
            hintStyle: const TextStyle(fontSize: 13, color: AppColors.muted),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFDCE3EA)),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const SizedBox(height: 14),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            disabledBackgroundColor: const Color(0xFF9E9E9E),
            disabledForegroundColor: Colors.white,
            minimumSize: const Size.fromHeight(46),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
          ),
          onPressed: _canDelete ? () => Navigator.pop(context, true) : null,
          child: const Text('Delete'),
        ),
      ],
    ),
  );
}