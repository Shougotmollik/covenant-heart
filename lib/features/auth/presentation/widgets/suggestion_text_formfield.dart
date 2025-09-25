import 'package:christian_dating_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:textfield_tags/textfield_tags.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:christian_dating_app/core/constants/app_colors.dart';

class SuggestionTextField extends StatefulWidget {
  final List<String> suggestions;
  final TextEditingController controller;
  final InputDecoration? decoration;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final String? Function(String?)? validator;
  final double maxHeight;

  const SuggestionTextField({
    Key? key,
    required this.suggestions,
    required this.controller,
    this.decoration,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.maxHeight = 200,
  }) : super(key: key);

  @override
  _SuggestionTextFieldState createState() => _SuggestionTextFieldState();
}

class _SuggestionTextFieldState extends State<SuggestionTextField> {
  final FocusNode _focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  List<String> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = widget.suggestions;
    _focusNode.addListener(_handleFocusChange);
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _removeOverlay();
    _focusNode.removeListener(_handleFocusChange);
    widget.controller.removeListener(_onTextChanged);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (_focusNode.hasFocus) {
      _updateFiltered(widget.controller.text);
      _showOverlay();
    } else {
      _removeOverlay();
    }
  }

  void _onTextChanged() {
    _updateFiltered(widget.controller.text);
    _overlayEntry?.markNeedsBuild();
    widget.onChanged?.call(widget.controller.text);
  }

  void _updateFiltered(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      _filtered = List.from(widget.suggestions);
    } else {
      _filtered = widget.suggestions
          .where((s) => s.toLowerCase().contains(q))
          .toList();
    }
  }

  void _showOverlay() {
    if (_overlayEntry != null) return;
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) {
        final fieldWidth = MediaQuery.of(context).size.width - 32;
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  _removeOverlay();
                  _focusNode.unfocus();
                },
                child: Container(),
              ),
            ),
            CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: const Offset(0, 48),
              child: Material(
                elevation: 4,
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(6),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: widget.maxHeight,
                    maxWidth: fieldWidth,
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final suggestion = _filtered[index];
                      return ListTile(
                        title: Text(
                          suggestion,
                          style: TextStyle(fontSize: 14.sp),
                        ),
                        onTap: () {
                          widget.controller.text = suggestion;
                          widget.controller.selection = TextSelection.fromPosition(
                            TextPosition(offset: suggestion.length),
                          );
                          widget.onChanged?.call(suggestion);
                          widget.onSubmitted?.call(suggestion);
                          _removeOverlay();
                          _focusNode.unfocus();
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: TextFormField(
        validator: widget.validator,
        controller: widget.controller,
        focusNode: _focusNode,
        style:  TextStyle(
          fontSize: 12.sp,
        ),
        decoration: widget.decoration ??
             InputDecoration(

              hintText: 'Type or Select',
              hintStyle: TextStyle(
                color: AppColors.hintText,
                fontSize: 12.sp,
              ),
               border: OutlineInputBorder(
                 gapPadding: 4,
                 borderSide: BorderSide(color: AppColors.border, width: 1),
                 borderRadius: BorderRadius.circular(8.r),
               ),
                focusedBorder: OutlineInputBorder(
                  gapPadding: 4,
                  borderSide: BorderSide(color: AppColors.border, width: 1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
               focusedErrorBorder: OutlineInputBorder(
                 gapPadding: 4,
                 borderSide: BorderSide(color: Colors.red, width: 1),
                 borderRadius: BorderRadius.circular(8.r),
               ),


            ),

        onTap: () {
          _updateFiltered(widget.controller.text);
          _showOverlay();
        },
        onFieldSubmitted: (value) {
          widget.onSubmitted?.call(value);
          _removeOverlay();
          _focusNode.unfocus();
        },
      ),
    );
  }
}
