import 'package:flutter/material.dart';

/// 多行输入组件

class MultilineInputView extends StatefulWidget {
  const MultilineInputView({
    super.key,
    this.initialText = '',
    this.maxLength = 500,
    this.onChanged,
    this.hintText,
    this.textStyle = const TextStyle(color: Colors.black, fontSize: 15),
    this.hintTextStyle = const TextStyle(color: Colors.grey, fontSize: 15),
    this.limitStyle = const TextStyle(color: Colors.grey, fontSize: 13),
    this.backgroundColor = const Color(0xFFF0F0F0),
    this.borderRadius,
    this.padding = const EdgeInsets.all(12),
    this.width,
    this.height,
  });

  final String initialText;
  final int maxLength;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final TextStyle textStyle;
  final TextStyle hintTextStyle;
  final TextStyle limitStyle;
  final Color backgroundColor;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsetsGeometry padding;
  final double? width;
  final double? height;

  @override
  State<MultilineInputView> createState() => _MultilineInputViewState();
}

class _MultilineInputViewState extends State<MultilineInputView> {
  late final TextEditingController _controller;
  late int _currentLength;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
    _currentLength = widget.initialText.length.clamp(0, widget.maxLength);
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final text = _controller.text;
    if (text.length > widget.maxLength) {
      final truncated = text.substring(0, widget.maxLength);
      _controller.value = TextEditingValue(
        text: truncated,
        selection: TextSelection.collapsed(offset: widget.maxLength),
      );
      _currentLength = widget.maxLength;
    } else {
      _currentLength = text.length;
    }
    widget.onChanged?.call(_controller.text);
    setState(() {});
  }

  @override
  void didUpdateWidget(covariant MultilineInputView old) {
    super.didUpdateWidget(old);
    if (widget.initialText != old.initialText &&
        widget.initialText != _controller.text) {
      _controller.text = widget.initialText;
    }
    if (widget.maxLength != old.maxLength &&
        _controller.text.length > widget.maxLength) {
      _controller.text = _controller.text.substring(0, widget.maxLength);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 文本输入 + 计数
    final inputArea = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            style: widget.textStyle,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: widget.hintTextStyle,
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: Text(
            '$_currentLength/${widget.maxLength}',
            style: widget.limitStyle,
          ),
        ),
      ],
    );

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: widget.borderRadius,
      ),
      padding: widget.padding,
      child: inputArea,
    );
  }
}
