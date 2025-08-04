import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/color.dart';

typedef PickerData<T> = List<List<T>>;
typedef LabelBuilder<T> = String Function(T value);
typedef PickerOnChanged<T> = void Function(int columnIndex, T selectedValue);

class PublishSelectablePickerView<T> extends StatefulWidget {
  final double height;
  final PickerData<T> columns;
  final List<T>? initialSelectedValues;
  final LabelBuilder<T> labelBuilder;
  final PickerOnChanged<T>? onChanged;

  const PublishSelectablePickerView({
    super.key,
    required this.columns,
    required this.labelBuilder,
    this.initialSelectedValues,
    this.onChanged,
    required this.height,
  });

  @override
  State<PublishSelectablePickerView<T>> createState() =>
      _PublishSelectablePickerViewState<T>();
}

class _PublishSelectablePickerViewState<T>
    extends State<PublishSelectablePickerView<T>> {
  late List<int> _selectedIndexes;

  @override
  void initState() {
    super.initState();
    _selectedIndexes = List.generate(
      widget.columns.length,
      (i) {
        if (widget.initialSelectedValues != null &&
            i < widget.initialSelectedValues!.length) {
          final index =
              widget.columns[i].indexOf(widget.initialSelectedValues![i]);
          return index >= 0 ? index : 0;
        }
        return 0;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final itemHeight = 50.w;
    return SizedBox(
      height: widget.height,
      child: Row(
        children: List.generate(widget.columns.length, (columnIndex) {
          final items = widget.columns[columnIndex];
          return Expanded(
            child: Stack(alignment: Alignment.center, children: [
              CupertinoPicker(
                selectionOverlay: const SizedBox.shrink(),
                scrollController: FixedExtentScrollController(
                  initialItem: _selectedIndexes[columnIndex],
                ),
                itemExtent: itemHeight,
                onSelectedItemChanged: (itemIndex) {
                  setState(() {
                    _selectedIndexes[columnIndex] = itemIndex;
                  });
                  widget.onChanged?.call(columnIndex, items[itemIndex]);
                },
                children: items
                    .map(
                      (e) => Expanded(
                        child: Center(
                          child: TextView(
                            text: widget.labelBuilder(e),
                            color: COLOR.color_333333,
                            fontSize: 20.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              Transform.translate(
                offset: Offset(0, itemHeight / 2),
                child: ImageView(
                  src: AppImagePath.promotion_gradient_hori,
                  height: 1.w,
                ),
              ),
              Transform.translate(
                offset: Offset(0, -itemHeight / 2),
                child: ImageView(
                  src: AppImagePath.promotion_gradient_hori,
                  height: 1.w,
                ),
              ),
            ]),
          );
        }),
      ),
    );
  }
}
