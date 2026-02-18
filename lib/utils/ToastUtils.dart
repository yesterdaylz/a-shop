import 'package:flutter/material.dart';

class Toastutils {
  static bool showLoading = false;
  static void showToast(BuildContext context, String message) {
    if (Toastutils.showLoading) {
      return;
    }
    Toastutils.showLoading = true;
    Future.delayed(Duration(seconds: 3),(){
      Toastutils.showLoading = false;

    });
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        width: 180,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 3),
        content: Text(message)),
    );

  }
}
  
