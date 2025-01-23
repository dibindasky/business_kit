import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryButtons extends StatelessWidget {
  const CategoryButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildCategoryButton('General', neonNewLinearGradient, context),
          adjustWidth(10.w),
          _buildCategoryButton(
              'Employee',
              const LinearGradient(
                colors: [kblack, kblack],
              ),
              context),
          adjustWidth(10.w),
          _buildCategoryButton(
              'Leave Policy',
              const LinearGradient(
                colors: [kblack, kblack],
              ),
              context),
          adjustWidth(10.w),
          _buildCategoryButton(
              'Deductions',
              const LinearGradient(
                colors: [kblack, kblack],
              ),
              context),
          adjustWidth(10.w),
          _buildCategoryButton(
              'Leave Policy',
              const LinearGradient(
                colors: [kblack, kblack],
              ),
              context),
          adjustWidth(10.w),
          _buildCategoryButton(
              'Deductions',
              const LinearGradient(
                colors: [kblack, kblack],
              ),
              context),
          adjustWidth(10.w),
        ],
      ),
    );
  }

  Widget _buildCategoryButton(
      String text, Gradient gradient, BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: FadeInRight(
        animate: true,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: kBorderRadius10,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ),
      ),
    );
  }
}
