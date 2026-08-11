import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/custom_text.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeProvider>();

    return SafeArea(
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        children: [
          CustomText(
            text: 'Appearance',
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 8.h),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: SwitchListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
              title: const CustomText(text: 'Dark Mode', fontSize: 14),
              subtitle: CustomText(
                text: themeModel.isDark ? 'On' : 'Off',
                fontSize: 12.sp,
              ),
              value: themeModel.isDark,
              onChanged: (_) => themeModel.toggleTheme(),
            ),
          ),
        ],
      ),
    );
  }
}
