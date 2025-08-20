import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/article_model.dart';
import '../widgets/custom_text.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: CustomText(
          text: "Article Details",
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              CustomText(
                text: article.title,
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: 12.h),
              Container(
                height: 200.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(Icons.article, size: 50.sp, color: Colors.grey[600]),
              ),
              SizedBox(height: 16.h),

              CustomText(
                text: article.body,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: 20.h),

              Row(
                children: [
                  Icon(Icons.person, size: 18.sp),
                  SizedBox(width: 6.w),
                  CustomText(
                    text: "Author ID: ${article.userId}",
                    fontSize: 14.sp,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Icon(Icons.confirmation_number, size: 18.sp),
                  SizedBox(width: 6.w),
                  CustomText(
                    text: "Post ID: ${article.id}",
                    fontSize: 14.sp,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
