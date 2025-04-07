import 'dart:convert';

import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// this widget will return the images under the text fieldor any widget it was wraped with
/// if the imagelist is not null then will return images
/// or if the listString is not null it will return the string as list
/// it also accepts two functions one on the clear(x) button tap removeItem one on the widget tap
class ImageOrTextPreviewUnderWidget extends StatelessWidget {
  const ImageOrTextPreviewUnderWidget({
    super.key,
    this.ontap,
    required this.child,
    this.removeItem,
    this.list,
    this.listString,
    this.onItemTap,
    this.deleteItemLoadingIndex,
  });

  final Widget child;

  /// on tap to the widget wrap by [ImageOrTextPreviewUnderWidget]
  final VoidCallback? ontap;

  /// call back for the remove item button
  final Function(int index)? removeItem;

  /// call back for on item tap in the preview list
  final Function(String? value, int index)? onItemTap;

  /// List of images to be shown under the [child]
  final List<String?>? list;

  /// List of String to be displayed under the [child]
  final List<String>? listString;

  /// bool used to show delteloade instead of remove button
  final int? deleteItemLoadingIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisSize: MainAxisSize.min,
        children: list != null
            ? [
                InkWell(onTap: ontap, child: child),
                list!.isNotEmpty ? adjustHieght(10) : adjustHieght(0),
                list!.isNotEmpty
                    ? SizedBox(
                        height: 80,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: list!.length,
                          itemBuilder: (context, index) {
                            String? image = list![index];
                            bool networkImage = false;
                            if (image != null) {
                              if (image.startsWith('https:/')) {
                                networkImage = true;
                              } else {
                                image = list![index]!.startsWith('data')
                                    ? list![index]!.substring(22)
                                    : list![index];
                              }
                            }
                            return SizedBox(
                              height: 80,
                              child: Stack(
                                alignment: AlignmentDirectional.topEnd,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (onItemTap != null) {
                                        onItemTap!(list![index], index);
                                      }
                                    },
                                    child: Container(
                                        margin: const EdgeInsets.only(
                                            left: 8, top: 8, right: 8),
                                        height: 80.w,
                                        width: 80.w,
                                        decoration: BoxDecoration(
                                            border:
                                                Border.all(color: kGreyNormal),
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(10)),
                                            color: smallBigGrey,
                                            image: image == null || networkImage
                                                ? null
                                                : DecorationImage(
                                                    onError: (a, b) {
                                                      const Icon(Icons
                                                          .image_not_supported_outlined);
                                                    },
                                                    image: MemoryImage(
                                                      base64.decode(image),
                                                    ),
                                                    fit: BoxFit.cover)),
                                        child: image == null || !networkImage
                                            ? const Icon(Icons
                                                .image_not_supported_outlined)
                                            : NetworkImageWithLoader(
                                                image,
                                                radius: 10,
                                              )),
                                  ),
                                  removeItem == null ||
                                          deleteItemLoadingIndex == index
                                      ? SizedBox(
                                          height: 15,
                                          width: 15,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Theme.of(context)
                                                  .primaryColor))
                                      : InkWell(
                                          onTap: () {
                                            if (removeItem != null) {
                                              removeItem!(index);
                                            }
                                          },
                                          child: removeIconButton(context),
                                        ),
                                ],
                              ),
                            );
                          },
                        ),
                      )
                    : const SizedBox(),
              ]
            : [
                InkWell(onTap: ontap, child: child),
                // listString!.isNotEmpty ? adjustHieght(0) : adjustHieght(0),
                listString!.isNotEmpty
                    ? SizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: listString!.length,
                          itemBuilder: (context, index) {
                            return SizedBox(
                              height: 50.w,
                              child: Stack(
                                alignment: AlignmentDirectional.topEnd,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      if (onItemTap != null) {
                                        onItemTap!(listString![index], index);
                                      }
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.all(7),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                        color: kneon.withOpacity(0.2),
                                      ),
                                      child: FittedBox(
                                        child: Text(
                                            listString![index].length > 20
                                                ? '${listString![index].substring(0, 17)} ...'
                                                : listString![index],
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall),
                                      ),
                                    ),
                                  ),
                                  removeItem == null ||
                                          deleteItemLoadingIndex == index
                                      ? const SizedBox()
                                      : InkWell(
                                          onTap: () {
                                            if (removeItem != null) {
                                              removeItem!(index);
                                            }
                                          },
                                          child: removeIconButton(context),
                                        ),
                                ],
                              ),
                            );
                          },
                        ),
                      )
                    : const SizedBox()
              ]);
  }

  Widget removeIconButton(
    BuildContext context,
  ) {
    return const ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(50)),
      child: ColoredBox(
          color: kblack,
          child: Padding(
            padding: EdgeInsets.all(2.0),
            child: Icon(Icons.close, size: 15, color: kwhite),
          )),
    );
  }
}
