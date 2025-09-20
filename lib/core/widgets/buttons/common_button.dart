// ignore_for_file: public_member_api_docs


import 'package:weather_app/core/extensions/extension.dart';
import 'package:weather_app/imports_bindings.dart';

///
class Button extends StatefulWidget {
  ///
  factory Button.filled({
    required String title,
    required void Function() ontap,
    TextStyle? style,
    double raduis = 8,
    bool isLoading = false,
    bool isDisabled = false,
    Size? size,
  }) {
    return Button._(
      title: title,
      ontap: ontap,
      raduis: raduis,
      isLoading: isLoading,
      style: style,
      isDisabled: isDisabled,
      size: size,
      color: switch (isDisabled) {
        true => AppColors.disableColorC7C3BE,
        false => AppColors.green079930,
      },
      side: BorderSide.none,
    );
  }

  ///
  factory Button.outlined({
    required String title,
    required void Function() ontap,
    required double raduis,
    TextStyle? style,
    bool? outlined,
  }) {
    return Button._(
      title: title,
      ontap: ontap,
      raduis: raduis,
      isLoading: false,
      outlined: outlined,
      style: style,
      isDisabled: false,
      color: Colors.transparent,
      side: const BorderSide(color: AppColors.green079930),
    );
  }

  ///
  const Button._({
    required this.title,
    required this.ontap,
    required this.raduis,
    required this.isLoading,
    required this.isDisabled,
    required this.color,
    required this.side,
    this.style,
    this.size,
    this.outlined,
  });

  final String title;
  final void Function() ontap;
  final TextStyle? style;
  final double raduis;
  final bool isLoading;
  final bool isDisabled;
  final Size? size;
  final Color color;
  final BorderSide side;
  final bool? outlined;

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child:
          widget.outlined ?? false
              ? GestureDetector(
                onTap: widget.ontap,
                child: Container(
                  height: 50.h,
                  width: context.width,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.disableColorC7C3BE),
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(widget.raduis),
                  ),
                  child: Center(
                    child: Text(
                      widget.title,
                      style: widget.style ?? AppStyles.text14Px.w600.primary,
                    ),
                  ),
                ),
              )
              : GestureDetector(
                onTap:
                    (!widget.isLoading && !widget.isDisabled)
                        ? () => widget.ontap()
                        : null,
                child: Container(
                  height: 50.h,
                  width: context.width,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color:
                          widget.isDisabled
                              ? AppColors.disableColorC7C3BE
                              : AppColors.green079930,
                    ),
                    color:
                        widget.isDisabled
                            ? AppColors.disableColorC7C3BE
                            : AppColors.green079930,
                    borderRadius: BorderRadius.circular(44.r),
                  ),
                  child: Center(
                    child:
                        widget.isLoading
                            // ? const SpinKitThreeBounce(
                            //   color: Colors.white,
                            //   size: 20,
                            // )
                            ? const CircularProgressIndicator()
                            : Text(
                              widget.title,
                              style:
                                  widget.style ??
                                  AppStyles.text16Px.w500.copyWith(
                                    color: AppColors.light,
                                  ),
                            ),
                  ),
                ),
              ),
      // : ElevatedButton(
      //     onPressed: (!widget.isLoading && !widget.isDisabled) ? () => widget.ontap() : null,
      //     child: widget.isLoading
      //         ? const SpinKitThreeBounce(
      //             color: Colors.white,
      //             size: 20,
      //           )
      //         : Text(
      //             widget.title,
      //             style: widget.style ?? AppStyles.text14Px.w600.light,
      //           ),
      //   ),
    );
  }
}
