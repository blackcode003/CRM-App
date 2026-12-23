import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../constants/app_colors.dart';
import '../../widgets/crm_form.dart';
import '../../widgets/dial_pad.dart';
import '../../widgets/tab_header.dart';

class DialerScreen extends StatefulWidget {
  const DialerScreen({super.key});
  @override
  State<DialerScreen> createState() => _DialerScreenState();
}

class _DialerScreenState extends State<DialerScreen> {
  String _number = '';
  bool _trackingOff = false;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    final granted = await Permission.phone.isGranted;
    if (mounted) setState(() => _trackingOff = !granted);
  }

  Future<void> _enable() async {
    final status = await Permission.phone.request();
    if (status.isPermanentlyDenied) await openAppSettings();
    await _checkPermission();
  }

  void _add(String key) {
    if (_number.length < 15) setState(() => _number += key);
  }

  void _delete() {
    if (_number.isNotEmpty) {
      setState(() => _number = _number.substring(0, _number.length - 1));
    }
  }

  Future<void> _createCustomer() async {
    final submitted = await CrmForm.open(context, phone: _number);
    if (submitted == true && mounted) showDemo(context, 'Demo: form submitted, not saved yet');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.pageTint,
    body: SafeArea(
      child: Column(
        children: [
          Row(
            children: [
              const BackButton(color: AppColors.subtitle),
              Expanded(child: _trackingOff ? _warning() : const SizedBox()),
              const SizedBox(width: 16),
            ],
          ),
          const Icon(Icons.person, size: 80, color: Colors.grey),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.brand,
              side: const BorderSide(color: AppColors.brand),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),
            onPressed: _createCustomer,
            icon: const Icon(Icons.person_add_alt),
            label: const Text('Create new customer'),
          ),
          _numberRow(),
          Expanded(child: DialPad(onKey: _add)),
          _callButton(),
          const SizedBox(height: 20),
        ],
      ),
    ),
  );

  Widget _warning() => FittedBox(
    fit: BoxFit.scaleDown,
    child: Row(
      children: [
        const Icon(Icons.error_outline, color: Colors.red, size: 20),
        const SizedBox(width: 6),
        const Text('SIM Call tracking is disabled', style: TextStyle(color: Colors.red)),
        TextButton(onPressed: _enable, child: const Text('Enable')),
      ],
    ),
  );

  Widget _numberRow() => Container(
    height: 60,
    margin: const EdgeInsets.fromLTRB(20, 8, 20, 8),
    decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.brand, width: 2))),
    child: Row(
      children: [
        const SizedBox(width: 48), // keeps the number centered
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(_number, style: const TextStyle(fontSize: 30)),
          ),
        ),
        GestureDetector(
          onLongPress: () => setState(() => _number = ''),
          child: IconButton(icon: const Icon(Icons.backspace_outlined), onPressed: _delete),
        ),
      ],
    ),
  );

  Widget _callButton() => Container(
    width: 76,
    height: 76,
    decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppColors.brandGradient),
    child: IconButton(
      color: Colors.white,
      iconSize: 36,
      icon: const Icon(Icons.call),
      onPressed: () => showDemo(
          context, _number.isEmpty ? 'Enter a number first' : 'Demo: no call placed to $_number'),
    ),
  );
}