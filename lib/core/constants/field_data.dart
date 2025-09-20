

import 'package:weather_app/imports_bindings.dart';

part 'field_data.freezed.dart';

///*
enum FieldType { word, checkbox, radio, date, image }

@freezed
class FieldData<T> with _$FieldData<T> {
  const factory FieldData({
    required FieldType type,
    void Function(List<({String label, T value})>)? onValueChanged,
    ValueNotifier<List<({String label, T value})>>? selectedValues,
    @Default(48) double tileHeight,
    @Default(4) int tileShowCount,
    @Default(8) double dividerHeight,
    @Default(1) int maxLines,
    @Default(TextCapitalization.none) TextCapitalization textCapitalization,
    @Default(TextAlign.start) TextAlign textAlign,
    @Default(false) bool autofocus,
    @Default(false) bool readOnly,
    @Default(false) bool onTapAlwaysCalled,
    @Default(2) double cursorWidth,
    @Default(false) bool obscureText,
    List<({String label, T value})>? items,
    String? label,
    TextStyle? labelStyle,
    bool? requiredLabel,
    Key? fieldKey,
    TextEditingController? controller,
    String? initialValue,
    FocusNode? focusNode,
    InputDecoration? decoration,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    TextStyle? style,
    StrutStyle? strutStyle,
    TextDirection? textDirection,
    TextAlignVertical? textAlignVertical,
    MaxLengthEnforcement? maxLengthEnforcement,
    int? minLines,
    bool? expands,
    int? maxLength,
    void Function(String)? onChanged,
    void Function(PointerDownEvent)? onTapOutside,
    void Function()? onEditingComplete,
    void Function(String)? onSubmitted,
    void Function(String?)? onSaved,
    void Function()? onTap,
    String? Function(String? text)? validator,
    List<TextInputFormatter>? inputFormatters,
    bool? enabled,
    double? cursorHeight,
    Radius? cursorRadius,
    Color? cursorColor,
    Color? cursorErrorColor,
    Brightness? keyboardAppearance,
    AutovalidateMode? autovalidateMode,
    DateTime? startTime,
    DateTime? endTime,
    BorderRadius? borderRadius,
  }) = _FieldData<T>;
}
