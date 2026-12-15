import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InputWidget extends StatefulWidget {
  final bool showVisibilityLabel;
  final Icon? prefixicon;
  final Icon? suffixicon;
  final Icon? suffixiconalter;
  final TextEditingController controller;
  final String hintText;
  final bool oscure;
  final bool? isenable;
  final TextInputType? typeKeyboard;
  final Function(String)? onChangeF;
  final Function? validator;
  final List<TextInputFormatter>? inputsFormaters;
  final bool selectAllOnTap;
  final Function? onTap;
  final bool border;
  final Function? onTapIcon;
  final Function? onSubmitted;
  final int maxLines;
  final bool next;
  final bool newLine;
  final double? sizeText;
  final TextAlign? textAlign;
  final Color? color;

  InputWidget({
    super.key,
    this.prefixicon,
    this.showVisibilityLabel = false,
    this.oscure = false,
    this.suffixicon,
    this.suffixiconalter,
    required this.hintText,
    required this.controller,
    this.isenable = true,
    this.typeKeyboard = TextInputType.text,
    this.newLine = false,
    this.onChangeF,
    this.inputsFormaters,
    this.validator,
    this.onTapIcon,
    this.onTap,
    this.next = true,
    this.border = false,
    this.onSubmitted,
    this.selectAllOnTap = false,
    this.sizeText,
    this.maxLines = 1,
    this.textAlign,
    this.color,
  });

  @override
  State<InputWidget> createState() => _InputWidgetState();
}

class _InputWidgetState extends State<InputWidget> {
  final focus = FocusNode();
  late bool obscured;
  @override
  void initState() {
    super.initState();
    obscured = widget.oscure;
    focus.addListener(_focusChanged);
  }

  void _focusChanged() => setState(() {});
  @override
  void dispose() {
    focus.removeListener(_focusChanged);
    focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    return Container(
      decoration: BoxDecoration(
        color: widget.color ?? context.elize.glass,
        border: Border.all(
            color: focus.hasFocus ? accent : context.elize.edge,
            width: focus.hasFocus ? 1.5 : 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextFormField(
        focusNode: focus,
        onFieldSubmitted: (_) => widget.onSubmitted?.call(),
        onTap: () {
          if (widget.selectAllOnTap) {
            widget.controller.selection = TextSelection(
                baseOffset: 0, extentOffset: widget.controller.text.length);
          } else {
            widget.onTap?.call();
          }
        },
        textInputAction: widget.next
            ? TextInputAction.next
            : widget.newLine
                ? TextInputAction.newline
                : TextInputAction.done,
        inputFormatters: widget.inputsFormaters,
        onChanged: widget.onChangeF,
        maxLines: widget.oscure ? 1 : widget.maxLines,
        enabled: widget.isenable,
        validator: (value) => widget.validator?.call(value),
        obscureText: obscured,
        controller: widget.controller,
        textAlign: widget.textAlign ?? TextAlign.start,
        keyboardType: widget.typeKeyboard,
        style: theme.textTheme.bodyMedium!.copyWith(
            fontSize: widget.sizeText ?? 14,
            color: theme.colorScheme.onSurface),
        decoration: InputDecoration(
          filled: false,
          hintText: widget.hintText,
          hintStyle: TextStyle(
              color: theme.colorScheme.onSecondary,
              fontSize: widget.sizeText ?? 14),
          prefixIcon: widget.prefixicon,
          prefixIconColor:
              focus.hasFocus ? accent : theme.colorScheme.onSecondary,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          suffixIcon: widget.oscure
              ? widget.showVisibilityLabel
                  ? TextButton(
                      onPressed: () => setState(() => obscured = !obscured),
                      child: Text(obscured ? 'Mostrar' : 'Ocultar'))
                  : IconButton(
                      tooltip: obscured
                          ? 'Mostrar contraseña'
                          : 'Ocultar contraseña',
                      onPressed: () => setState(() => obscured = !obscured),
                      icon: obscured
                          ? widget.suffixicon ??
                              const Icon(Icons.visibility_off_outlined)
                          : widget.suffixiconalter ??
                              const Icon(Icons.visibility_outlined))
              : widget.onTapIcon != null
                  ? IconButton(
                      onPressed: () => widget.onTapIcon!(),
                      icon: widget.suffixicon ?? const Icon(Icons.search))
                  : null,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        ),
      ),
    );
  }
}
