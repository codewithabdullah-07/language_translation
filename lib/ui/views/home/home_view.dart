import 'package:flutter/material.dart';
import 'package:multi_language/core/constants/app_string.dart';
import 'package:stacked/stacked.dart';
import 'package:easy_localization/easy_localization.dart';

import 'home_viewmodel.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomeViewModel>.reactive(
      viewModelBuilder: () => HomeViewModel(),
      builder: (context, model, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(AppStrings.title.tr()),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // Title
                Text(
                  AppStrings.title.tr(),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // Description
                Text(
                  AppStrings.desc.tr(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 40),

                // Language Buttons
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [

                    ElevatedButton(
                      onPressed: () => model.changeLanguage(context, 'en'),
                      child: Text('btn_en'.tr()),
                    ),

                    ElevatedButton(
                      onPressed: () => model.changeLanguage(context, 'ur'),
                      child: Text('btn_ur'.tr()),
                    ),

                    ElevatedButton(
                      onPressed: () => model.changeLanguage(context, 'ar'),
                      child: Text('btn_ar'.tr()),
                    ),

                    ElevatedButton(
                      onPressed: () => model.changeLanguage(context, 'hi'),
                      child: Text('btn_hi'.tr()),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}