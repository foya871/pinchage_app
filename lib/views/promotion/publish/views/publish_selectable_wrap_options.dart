import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/utils/color.dart';

class SelectableWrapOptions<T> extends StatefulWidget {
  final List<T> options;
  final List<T>? initialSelected;
  final double? itemWidth;
  final double spacing;
  final ValueChanged<List<T>>? onChanged;
  final String Function(T) labelBuilder;
  final bool isMultiSelect;

  const SelectableWrapOptions({
    super.key,
    required this.options,
    this.initialSelected,
    this.onChanged,
    this.spacing = 5,
    required this.labelBuilder,
    this.itemWidth,
    this.isMultiSelect = false,
  });

  @override
  State<SelectableWrapOptions<T>> createState() =>
      _SelectableWrapOptionsState<T>();
}

class _SelectableWrapOptionsState<T> extends State<SelectableWrapOptions<T>> {
  late List<T> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List<T>.from(widget.initialSelected ?? []);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: widget.spacing,
      runSpacing: widget.spacing,
      children: widget.options.map(_buildOption).toList(),
    );
  }

  Widget _buildOption(T element) {
    final bool isSelected = _selected.contains(element);

    return IntrinsicWidth(
      child: GestureDetector(
        onTap: () {
          setState(() {
            if (widget.isMultiSelect) {
              if (isSelected) {
                _selected.remove(element);
              } else {
                _selected.add(element);
              }
            } else {
              _selected = [element];
            }
          });
          widget.onChanged?.call(List<T>.from(_selected));
        },
        child: Container(
          alignment: Alignment.center,
          height: 30.w,
          width: widget.itemWidth,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? COLOR.color_C74E42
                : COLOR.color_999999.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(30.w / 2),
          ),
          child: Text(
            widget.labelBuilder(element),
            style: TextStyle(
              fontSize: 14.w,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              color: isSelected ? Colors.white : COLOR.color_666666,
            ),
          ),
        ),
      ),
    );
  }
}
