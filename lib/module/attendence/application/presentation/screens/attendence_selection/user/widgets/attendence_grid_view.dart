import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/widgets/grid_container.dart';
import 'package:flutter/material.dart';

class AttendenceSelectionGridView extends StatelessWidget {
  final List<String> images;
  final List<String> titles;
  final List<void Function()> onTaps;
  final String tab;
  const AttendenceSelectionGridView({
    super.key,
    required this.images,
    required this.titles,
    required this.onTaps,
    required this.tab,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tab,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  )),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: images.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 3,
              crossAxisSpacing: 2,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              return FadeInDown(
                from: 20,
                animate: true,
                child: AttendenceGridContainer(
                  imageUrl: images[index],
                  title: titles[index],
                  onTap: onTaps[index],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
