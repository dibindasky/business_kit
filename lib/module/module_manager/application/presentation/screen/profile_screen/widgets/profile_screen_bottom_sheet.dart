// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:io';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/profile_controller/profile_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

class ProfileBottomSheet extends StatefulWidget {
  const ProfileBottomSheet({Key? key}) : super(key: key);

  @override
  _ProfileBottomSheetState createState() => _ProfileBottomSheetState();
}

class _ProfileBottomSheetState extends State<ProfileBottomSheet> {
  final CropController _cropController = CropController();

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.find<ProfileController>();

    return SizedBox(
      height: 120,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildOption(
                context: context,
                icon: Icons.camera_alt,
                label: 'Camera',
                color: kneon,
                onTap: () async {
                  final pickedImage =
                      await pickImage(source: ImageSource.camera);
                  if (pickedImage != null) {
                    _showCropper(context, pickedImage);
                  }
                },
              ),
              _buildOption(
                context: context,
                icon: Icons.photo_library,
                label: 'Gallery',
                color: kneon,
                onTap: () async {
                  try {
  final pickedImage = await pickImage(source: ImageSource.gallery);
  if (pickedImage != null) {
    File? compressedFile = await compressImage(pickedImage);
    _showCropper(context, compressedFile!);
  }
} catch (e, st) {
  debugPrint('Error picking image: $e');
  debugPrintStack(stackTrace: st);
}
                },
              ),
              controller.image.value.isEmpty
                  ? const SizedBox()
                  : _buildOption(
                      context: context,
                      icon: Icons.delete,
                      label: 'Remove',
                      color: kred,
                      onTap: () {
                        controller.profileImageDelete();
                        GoRouter.of(context).pop();
                      },
                    ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOption({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(color: kGreyNormal),
          ),
        ],
      ),
    );
  }

  Future<File?> pickImage({ImageSource source = ImageSource.gallery}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  void _showCropper(BuildContext context, File imageFile) {
    GoRouter.of(context).pushNamed(Routes.profileImageCropper, extra: {
      'cropController': _cropController,
      'imageFile': imageFile,
    });
  }
}

Future<File?> compressImage(File file) async {
  final XFile? result = await FlutterImageCompress.compressAndGetFile(
    file.absolute.path,
    '${file.parent.path}/temp_compressed.jpg',
    quality: 70, // Adjust quality as needed
  );

  if (result == null) return null;
  return File(result.path); // Convert XFile to File
}

class ProfileImageCropper extends StatelessWidget {
  const ProfileImageCropper(
      {super.key,
      required CropController cropController,
      required this.imageFile})
      : _cropController = cropController;

  final CropController _cropController;
  final File imageFile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onSecondary,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.onSecondary,
        title: Text("Crop Your Profile Image",
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontSize: 13.sp)),
        leading: GestureDetector(
          onTap: () {
            GoRouter.of(context).pop();
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.onTertiary,
              child: Icon(
                Icons.arrow_back_ios_new,
                size: 16.sp,
                color: Theme.of(context).colorScheme.onSecondary,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: AspectRatio(
          aspectRatio: .6,
          child: SizedBox(
            width: double.infinity,
            child: Crop(
              progressIndicator: const CircularProgressIndicator(
                strokeWidth: 2,
              ),
              maskColor: kblack.withOpacity(0.7),
              image: File(imageFile.path).readAsBytesSync(),
              controller: _cropController,
              aspectRatio: 1 / 1,
              withCircleUi: false,
              onCropped: (croppedData) {
                final croppedImage1 = base64Encode(croppedData);

                Get.find<ProfileController>()
                    .profileImageEdit(context, croppedImage1);

                // Close the cropping screen
                GoRouter.of(context).pop();
                GoRouter.of(context).pop();
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _cropController.crop(),
        child: const Icon(Icons.check),
      ),
    );
  }
}
