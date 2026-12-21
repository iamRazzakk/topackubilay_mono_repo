import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../data/models/technician_profile_model.dart';

typedef ServiceSubmit =
    Future<bool> Function({
      required String name,
      required double price,
      required String level,
    });

/// Bottom sheet to add or edit a priced service. Closes itself when [onSubmit] succeeds.
class ServiceFormSheet extends StatefulWidget {
  const ServiceFormSheet({super.key, required this.onSubmit, this.service});

  final TechnicianService? service;
  final ServiceSubmit onSubmit;

  static Future<void> show({
    TechnicianService? service,
    required ServiceSubmit onSubmit,
  }) => Get.bottomSheet<void>(
    ServiceFormSheet(service: service, onSubmit: onSubmit),
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
  );

  @override
  State<ServiceFormSheet> createState() => _ServiceFormSheetState();
}

class _ServiceFormSheetState extends State<ServiceFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name = TextEditingController(
    text: widget.service?.name ?? '',
  );
  late final TextEditingController _price = TextEditingController(
    text: widget.service == null
        ? ''
        : widget.service!.price.toStringAsFixed(
            widget.service!.price % 1 == 0 ? 0 : 2,
          ),
  );
  late String _level = widget.service?.level ?? 'regular';
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final ok = await widget.onSubmit(
      name: _name.text.trim(),
      price: Validators.parseNumber(_price.text) ?? 0,
      level: _level,
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) Get.back<void>();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                widget.service == null ? 'Add service' : 'Edit service',
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 16.h),
              AppTextField(
                controller: _name,
                label: 'Service name',
                hint: 'e.g. Boiler maintenance',
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                validator: (value) =>
                    Validators.required(value, 'Service name'),
              ),
              SizedBox(height: 14.h),
              AppTextField(
                controller: _price,
                label: 'Price (€)',
                hint: '0.00',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) =>
                    Validators.number(value, label: 'Price', min: 0),
              ),
              SizedBox(height: 14.h),
              Text(
                'Level',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 6.h),
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'regular',
                      label: Text('Regular'),
                      icon: Icon(Icons.schedule_rounded),
                    ),
                    ButtonSegment(
                      value: 'emergency',
                      label: Text('Emergency'),
                      icon: Icon(Icons.bolt_rounded),
                    ),
                  ],
                  selected: {_level},
                  onSelectionChanged: (value) =>
                      setState(() => _level = value.first),
                ),
              ),
              SizedBox(height: 20.h),
              AppButton(
                label: widget.service == null ? 'Add service' : 'Save changes',
                isLoading: _saving,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
