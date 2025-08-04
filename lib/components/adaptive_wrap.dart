import 'package:flutter/material.dart';

/// A widget that lays out its children in a Wrap and automatically
/// adapts each child's width to evenly fill the available width,
/// considering the provided spacing.
class AdaptiveWrap<T> extends StatelessWidget {
  /// List of items to render.
  final List<T> items;

  /// Builder that converts an item into its corresponding widget.
  /// The provided width should be used as the child's width.
  final Widget Function(BuildContext context, T item, double width) itemBuilder;

  /// Horizontal spacing between items.
  final double spacing;

  /// Vertical spacing between runs.
  final double runSpacing;

  /// Maximum width the AdaptiveWrap can occupy.
  final double? maxWidth;

  /// Optional minimum width per item. Defaults to zero.
  final double minItemWidth;

  /// Creates an AdaptiveWrap.
  const AdaptiveWrap({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.spacing = 0,
    this.runSpacing = 0,
    this.maxWidth,
    this.minItemWidth = 0,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = maxWidth != null
            ? maxWidth!.clamp(0, constraints.maxWidth)
            : constraints.maxWidth;

        // Determine number of items per row by increasing count until
        // the computed width is less than minItemWidth.
        int cols = items.length;
        double itemWidth = (availableWidth - spacing * (cols - 1)) / cols;
        while (cols > 1 && itemWidth < minItemWidth) {
          cols--;
          itemWidth = (availableWidth - spacing * (cols - 1)) / cols;
        }
        // Enforce at least one column
        cols = cols.clamp(1, items.length);
        itemWidth = (availableWidth - spacing * (cols - 1)) / cols;

        return SizedBox(
          width: maxWidth != null ? availableWidth : null,
          child: Wrap(
            spacing: spacing,
            runSpacing: runSpacing,
            children: items.map((item) {
              return SizedBox(
                width: itemWidth,
                child: itemBuilder(context, item, itemWidth),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
