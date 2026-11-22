import 'package:edupro/core/helpers/app_colors.dart';
import 'package:get/get.dart';

///Generates a template snack bar.
void makeSnackbar({required String title, required String extra}) {
  // Confirm the user what happend.
  Get.snackbar(
    title,
    extra,
    backgroundColor: AppColors.marinerNormal,
    colorText: AppColors.primaryColor,
  );
}
