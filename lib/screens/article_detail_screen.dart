import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/article_model.dart';
import '../widgets/custom_text.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Article article;
  const ArticleDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final barColor = isDark
        ? Colors.black.withOpacity(0.35)
        : Colors.white.withOpacity(0.55);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: barColor,
        title: CustomText(
          text: 'Article ${article.id}',
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.network(
                  article.imageUrl,
                  height: 220.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return SizedBox(
                      height: 220.h,
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) =>
                      Placeholder(fallbackHeight: 220.h),
                ),
              ),
              SizedBox(height: 16.h),
              CustomText(
                text: article.title,
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 6.h),
              CustomText(
                text: 'NASA ID: ${article.id}',
                fontSize: 12.sp,
                fontStyle: FontStyle.italic,
              ),
              SizedBox(height: 16.h),
              CustomText(text: article.body, fontSize: 14.sp),
            ],
          ),
        ),
      ),
    );
  }
}
