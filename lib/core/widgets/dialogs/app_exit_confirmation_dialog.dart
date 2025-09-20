import 'package:weather_app/core/extensions/typography_extension.dart';
import 'package:weather_app/imports_bindings.dart';

class AppExitConfirmationDialog extends StatelessWidget {
  const AppExitConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Exit App',
            textAlign: TextAlign.center,
            style: AppStyles.text18Px.w600.dark.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ).pOnly(top: 20.r, bottom: 10.r),
          Text(
            'Do you really want to go back?',
            textAlign: TextAlign.center,
            style: AppStyles.text14Px.w500.copyWith(
              color: const Color.fromRGBO(138, 138, 138, 1),
            ),
          ).pOnly(bottom: 28.r),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.blueAccent,
                    side: const BorderSide(color: AppColors.primaryColorF1AE49),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.r,
                      vertical: 10.r,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(44.r),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(false);
                  },
                  child: Text(
                    'Cancel',
                    style: AppStyles.text16Px.w500.copyWith(
                      color: AppColors.primaryColorF1AE49,
                    ),
                  ),
                ),
              ),
              14.horizontalSpace,
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop(true);
                  },
                  child: Container(
                    height: 40.h,
                    width: context.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18.r),
                      color: AppColors.primaryColorF1AE49,
                    ),
                    child: Center(
                      child: Text(
                        'Ok',
                        style: AppStyles.text16Px.w500.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColors.light,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ).pxy(x: 18.r),
          20.verticalSpace,
        ],
      ),
    );
  }
}
