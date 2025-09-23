import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:load_switch/load_switch.dart';

import '../../../../core/constants/app_colors.dart';

class CustomSwitch extends StatefulWidget {
  /// The current persisted value from backend/local storage
  final bool value;

  /// Async toggle handler
  /// Must return the *final* value after API call
  final Future<bool> Function(bool newValue) onToggle;

  const CustomSwitch({
    super.key,
    required this.value,
    required this.onToggle,
  });

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  late bool _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value;
  }

  @override
  void didUpdateWidget(covariant CustomSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _currentValue = widget.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadSwitch(
      value: _currentValue,
      width: 36.w,
      height: 16.w,
      future: () async {
        try {
          // Call API and return final state
          final result = await widget.onToggle(!_currentValue);
          return result;
        } catch (e) {
          // API failed → keep old value
          debugPrint("Toggle failed: $e");
          return _currentValue;
        }
      },
      style: SpinStyle.material,
      curveIn: Curves.easeInBack,
      curveOut: Curves.easeOutBack,
      animationDuration: const Duration(milliseconds: 500),
      switchDecoration: (value, _) => BoxDecoration(
        color: value
            ? AppColors.primary.withOpacity(0.5)
            : AppColors.hintText.withOpacity(0.5),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: value
                ? AppColors.primary.withOpacity(0.1)
                : AppColors.hintText.withOpacity(0.1),
            spreadRadius: 5,
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      spinColor: (value) =>
      value ? AppColors.primary : const Color.fromARGB(255, 255, 77, 77),
      spinStrokeWidth: 1,
      thumbDecoration: (value, _) => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: value
                ? AppColors.primary.withOpacity(0.1)
                : AppColors.hintText.withOpacity(0.1),
            spreadRadius: 5,
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      onChange: (v) {
        setState(() => _currentValue = v);
      },
      onTap: (v) {},
    );
  }
}