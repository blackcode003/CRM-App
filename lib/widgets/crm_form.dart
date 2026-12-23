import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import 'app_button.dart';
import 'form_fields.dart';
import 'form_section.dart';
import 'gradient_header.dart';
import 'tab_header.dart';
import 'upload_box.dart';

/// Add-customer form. Open it from anywhere with CrmForm.open(context).
/// Returns true when the form is submitted.
class CrmForm extends StatefulWidget {
  final String phone; // prefills the mobile number
  const CrmForm({super.key, this.phone = ''});

  static Future<bool?> open(BuildContext context, {String phone = ''}) => Navigator.push<bool>(
      context, MaterialPageRoute(builder: (_) => CrmForm(phone: phone)));

  @override
  State<CrmForm> createState() => _CrmFormState();
}

class _CrmFormState extends State<CrmForm> {
  final _formKey = GlobalKey<FormState>();
  late final _mobile = TextEditingController(text: _localNumber(widget.phone));
  String? _country = 'India', _state, _city, _source, _status, _priority, _user;

  static const _states = ['Maharashtra', 'Madhya Pradesh', 'Gujarat', 'Karnataka', 'Delhi'];
  static const _cities = ['Nagpur', 'Mumbai', 'Pune', 'Indore', 'Ahmedabad', 'Bengaluru', 'Delhi'];

  static final _phoneFormat = [
    FilteringTextInputFormatter.digitsOnly,
    LengthLimitingTextInputFormatter(10),
  ];

  /// Drops +91 and symbols, keeping at most 10 digits.
  static String _localNumber(String phone) {
    var digits = phone.replaceFirst('+91', '').replaceAll(RegExp(r'\D'), '');
    if (digits.length > 10) digits = digits.substring(digits.length - 10);
    return digits;
  }

  @override
  void dispose() {
    _mobile.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, true);
    } else {
      showDemo(context, 'Please fill the required fields');
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.pageTint,
    body: Column(
      children: [
        _header(),
        Expanded(
          child: SafeArea(
            top: false,
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Mobile and name stay fixed while the rest scrolls.
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Column(children: [
                      CrmTextField(
                        label: 'Mobile Number',
                        controller: _mobile,
                        required: true,
                        hint: 'Enter your phone number',
                        keyboard: TextInputType.phone,
                        formatters: _phoneFormat,
                        prefix: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            Text('🇮🇳', style: TextStyle(fontSize: 24)),
                            SizedBox(width: 10),
                            Text('+91', style: TextStyle(fontSize: 16, color: AppColors.muted)),
                          ]),
                        ),
                        validator: (v) =>
                        v?.length == 10 ? null : 'Enter a 10-digit mobile number',
                      ),
                      const CrmTextField(label: 'Name', hint: 'Enter name'),
                    ]),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
                      child: Column(children: [
                        _personal(),
                        _customFields(),
                        _prioritySection(),
                        _others(),
                        AppButton(label: 'Submit', showArrow: false, onPressed: _submit),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _header() => const GradientHeader(
    child: SizedBox(
      height: 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(alignment: Alignment.centerLeft, child: BackButton(color: Colors.white)),
          Text('CRM',
              style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700)),
        ],
      ),
    ),
  );

  Widget _personal() => FormSection(
    title: 'Personal Information',
    children: [
      const CrmTextField(
          label: 'Email', hint: 'Enter email', keyboard: TextInputType.emailAddress),
      const CrmTextField(label: 'Company name', hint: 'Enter Company name'),
      const CrmTextField(label: 'Address', hint: 'Enter address'),
      CrmDropdown(
        label: 'Country',
        options: const ['India'],
        value: _country,
        clearable: true,
        onChanged: (v) => setState(() {
          _country = v;
          _state = _city = null;
        }),
      ),
      const CrmTextField(
          label: 'PinCode', hint: 'Enter PinCode', keyboard: TextInputType.number),
      CrmDropdown(
        label: 'State',
        hint: 'Select state',
        options: _country == null ? const [] : _states,
        value: _state,
        onChanged: (v) => setState(() => _state = v),
      ),
      CrmDropdown(
        label: 'City',
        hint: 'Select city',
        options: _country == null ? const [] : _cities,
        value: _city,
        onChanged: (v) => setState(() => _city = v),
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
              child: CrmTextField(label: 'Alternate name', hint: 'Enter Alternate name')),
          const SizedBox(width: 10),
          Expanded(
            child: CrmTextField(
              label: 'Alternate phone',
              hint: 'Enter Alternate phone',
              keyboard: TextInputType.phone,
              formatters: _phoneFormat,
            ),
          ),
        ],
      ),
    ],
  );

  Widget _customFields() => FormSection(
    title: 'Custom Fields',
    children: [
      CrmDropdown(
        label: 'Source',
        options: const ['Website', 'Referral', 'Social media', 'Walk-in'],
        value: _source,
        onChanged: (v) => setState(() => _source = v),
      ),
      CrmDropdown(
        label: 'Status',
        required: true,
        options: const ['New', 'Interested', 'Not interested', 'Converted'],
        value: _status,
        onChanged: (v) => setState(() => _status = v),
      ),
    ],
  );

  Widget _prioritySection() => FormSection(
    title: 'Priority',
    children: [
      CrmDropdown(
        label: 'Priority',
        options: const ['High', 'Medium', 'Low'],
        value: _priority,
        onChanged: (v) => setState(() => _priority = v),
      ),
      CrmDropdown(
        label: 'Allocate To',
        hint: 'Select user',
        options: const [AppStrings.userName],
        value: _user,
        onChanged: (v) => setState(() => _user = v),
      ),
      const Padding(
        padding: EdgeInsets.only(bottom: 16),
        child: Text('The selected agent will receive this lead as an allocation',
            style: TextStyle(fontSize: 13, color: AppColors.subtitle)),
      ),
    ],
  );

  Widget _others() => FormSection(
    title: 'Others',
    children: [
      Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text('Location service disabled',
              style: TextStyle(fontSize: 16, color: AppColors.chipSelected)),
          TextButton(
            onPressed: () => showDemo(context, 'Demo: location permission coming soon'),
            child: const Text('Grant', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
      const Text('Please enable location permission',
          textAlign: TextAlign.center, style: TextStyle(color: AppColors.subtitle)),
      const SizedBox(height: 32),
      Labeled(
        label: 'Documents',
        child: UploadBox(onTap: () => showDemo(context, 'Demo: upload coming soon')),
      ),
      const CrmTextField(
          label: 'Notes', maxLines: 6, maxLength: 800, keyboard: TextInputType.multiline),
    ],
  );
}