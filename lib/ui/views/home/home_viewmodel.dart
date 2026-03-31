import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:easy_localization/easy_localization.dart';

class HomeViewModel extends BaseViewModel {

  void changeLanguage(BuildContext context, String code) {
    context.setLocale(Locale(code));
    notifyListeners();
  }
}