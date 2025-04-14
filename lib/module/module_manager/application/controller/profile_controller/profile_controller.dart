import 'dart:async';
import 'dart:developer';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/module/module_manager/data/service/profile/profile_service.dart';
import 'package:bizkit/module/module_manager/data/sqflite/users_local_service.dart';
import 'package:bizkit/module/module_manager/domain/model/profile_model/profile_model.dart';
import 'package:bizkit/module/module_manager/domain/repository/service/profile_repo/profile_repo.dart';
import 'package:bizkit/module/module_manager/domain/repository/sqflite/users_local_service_repo.dart';
import 'package:bizkit/module/task/data/local_storage/local_storage_preference.dart';
import 'package:bizkit/packages/device_info/device_ino.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/image_picker/image_picker.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:bizkit/module/biz_card/data/local_storage/local_storage_preference.dart';

class ProfileController extends GetxController {
  TextEditingController userPhone = TextEditingController();
  TextEditingController userMail = TextEditingController();
  TextEditingController userName = TextEditingController();

  ProfileRepo profileService = ProfileService();
  UsersLocalRepo userLocalRepo = UsersLocalService();

  ///loading state
  RxBool nameChangingLoading = false.obs;
  RxBool emailChangingLoading = false.obs;
  RxBool phoneChangingLoading = false.obs;
  RxBool imageChangingLoading = false.obs;
  RxBool otpChangingLoading = false.obs;

  //initial loading at the time of data fetching
  RxBool isLoadingImage = false.obs;
  RxBool isLoadingName = false.obs;
  RxBool isLoadingEmail = false.obs;
  RxBool isLoadingPhone = false.obs;

  ///get datas to these varibales
  RxString name = ''.obs;
  RxString email = ''.obs;
  RxString phone = ''.obs;
  RxString image = ''.obs;

  ///check the initial data changed or not in ui using these varibales
  String checkName = '';
  String checkEmail = '';
  String checkPhone = '';

  GlobalKey<FormState> mailKey = GlobalKey<FormState>();
  GlobalKey<FormState> phoneKey = GlobalKey<FormState>();

  /// Boolean value to check whether the user wants to store [Bizcard] locally.
  RxBool isBizCardStorageEnabled = false.obs;

  /// Boolean value to check whether the user wants to store [Task] locally.
  RxBool isTaskStorageEnabled = false.obs;

  @override
  onInit() {
    super.onInit();
    // getProfileDetails();
    fetchBizCardStoragePreference();
    fetchTaskStoragePreference();
  }

  @override
  void onClose() {
    userPhone.dispose();
    userMail.dispose();
    super.onClose();
  }

  /// update firebase notification token
  Future<void> updateFcmToken() async {
    await profileService.updateFcmToken(data: {
      "device_id": await DeviceInformation.getDeviceInformation(),
      "fcm_token":
          await Get.find<AuthenticationController>().getFcmToken() ?? ''
    });
  }

  /// Function to retrieve the user's preference for storing BizCards locally.
  fetchBizCardStoragePreference() async {
    final isEnabled =
        await LocalStoragePreferenceCard.getStoreCardLocalyOrNot();

    if (isEnabled != null) {
      isBizCardStorageEnabled.value = isEnabled;
    }
  }

  /// Function to save the user's preference for storing BizCards locally.
  saveBizCardStoragePreference() async {
    await LocalStoragePreferenceCard.setStoreCardLocalyOrNot(
        isBizCardStorageEnabled.value);
  }

  /// Function to retrieve the user's preference for storing Tasks locally.
  fetchTaskStoragePreference() async {
    final isEnabled = await LocalStoragePreferenceTask.isTaskCachingEnabled();

    if (isEnabled != null) {
      isTaskStorageEnabled.value = isEnabled;
    }
  }

  /// Function to save the user's preference for storing Tasks locally.
  saveTaskStoragePreference() async {
    await LocalStoragePreferenceTask.setTaskCachingEnabled(
        isTaskStorageEnabled.value);
  }

  clearBizcardLocalStorage(BuildContext context) async {
    final result = await userLocalRepo.clearBizcardLocalStorage();
    result.fold((failure) {
      showCustomToast(message: 'Failed to clear "Bizcard Module" local data');
      // print("delete Data From Local --> ${failure.message}");
      // GoRouter.of(context).pop();
    }, (success) {
      showCustomToast(
          message: '"Bizcard Module" Local storage data cleared successfully');
      // print("deleteAllDataFromLocal ==> success local data delete");
      // GoRouter.of(context).pop();
    });
  }

  clearTaskLocalStorage(BuildContext context) async {
    final result = await userLocalRepo.clearTaskLocalStorage();
    result.fold((failure) {
      showCustomToast(message: 'Failed to clear "Task Module" local data');
      // print("delete Data From Local --> ${failure.message}");
      // GoRouter.of(context).pop();
    }, (success) {
      showCustomToast(
          message: '"Task Module" Local storage data cleared successfully');
      // print("deleteAllDataFromLocal ==> success local data delete");
      // GoRouter.of(context).pop();
    });
  }

  /// get profile details for user Profile edit
  void getProfileDetails() async {
    try {
      userName.clear();
      userMail.clear();
      userPhone.clear();
      image.value = '';

      isLoadingImage.value = true;
      isLoadingName.value = true;
      isLoadingEmail.value = true;
      isLoadingPhone.value = true;
      final result = await profileService.getUserProfileData();
      result.fold((left) => isLoadingImage.value = false, (right) {
        name.value = right.name ?? '';
        checkName = right.name ?? '';
        userName.text = right.name ?? '';
        email.value = right.email ?? '';
        checkEmail = right.email ?? '';
        userMail.text = right.email ?? '';
        log(right.profileImage.toString());
        log('get profile success');
        // Remove +91 from number
        String editNumber = (right.phoneNumber ?? '').replaceFirst('+91', '');
        phone.value = editNumber;
        checkPhone = editNumber;
        userPhone.text = editNumber;
        isLoadingImage.value = false;
        image.value = right.profileImage ?? '';
      });
    } catch (e) {
      log('Error fetching profile details: $e');
      // Optionally, show a snackbar or error message
    } finally {
      Timer(const Duration(seconds: 2), () {
        isLoadingImage.value = false;
        isLoadingName.value = false;
        isLoadingEmail.value = false;
        isLoadingPhone.value = false;
      });
    }
  }

  void nameOnChanges(String name) {
    this.name.value = name;
  }

  void emailOnChanges(String email) {
    this.email.value = email;
  }

  void phoneOnChanges(String phone) {
    this.phone.value = phone;
  }

  /// show dialogue for picking camera iamge and gallery iamge
  void profileIamgePicking(BuildContext context, bool camOrGal) async {
    await ImagePickerClass.getImage(camera: camOrGal).then((data) {
      if (data != null) {
        profileImageEdit(context, data.base64 ?? '');
      }
    });
  }

  void profileImageEdit(BuildContext context, String imagePath) async {
    imageChangingLoading.value = true;
    ProfileModel profileModel = ProfileModel(profileImage: imagePath);
    final result = await profileService.editNameAndProfileImage(
        profileModel: profileModel);
    result.fold((left) {
      showCustomToast(message: 'something went wrong', backgroundColor: kred);
      imageChangingLoading.value = false;
    }, (right) {
      showCustomToast(message: 'Successfully updated');
      image.value = right.profileImage ?? '';
      imageChangingLoading.value = false;
    });
  }

  profileImageDelete() async {
    imageChangingLoading.value = true;
    final result = await profileService.deleteProfile();
    result.fold((failure) {
      imageChangingLoading.value = false;
      showCustomToast(message: 'something went wrong', backgroundColor: kred);
    }, (success) {
      imageChangingLoading.value = false;
      image.value = '';
      showCustomToast(message: 'Successfully updated', backgroundColor: kblack);
    });
  }

  void profileNameEditSave(BuildContext context) async {
    nameChangingLoading.value = true;
    ProfileModel profileModel = ProfileModel(name: name.value);
    final result = await profileService.editNameAndProfileImage(
        profileModel: profileModel);
    result.fold((left) {
      showCustomToast(backgroundColor: kred, message: 'something went wrong');
      nameChangingLoading.value = false;
    }, (right) async {
      showCustomToast(message: 'Successfully updated');
      name.value = right.name ?? '';
      checkName = right.name ?? '';
      nameChangingLoading.value = false;
      await SecureStorage.setUserName(userName: name.value);
      Get.find<AuthenticationController>().userName.value = name.value;
      final model = await SecureStorage.getToken();
      await userLocalRepo.addUserToLocalStorageIfNotPresentInStorage(
          model: model);
    });
  }

  Future<void> updateEmail(BuildContext context,
      [bool isResend = false]) async {
    if (mailKey.currentState!.validate()) {
      emailChangingLoading.value = true;
      if (isResend) {
        Get.find<AuthenticationController>().loadingResendOtp.value = true;
      }
      ProfileModel profileModel = ProfileModel(email: email.value);
      final result =
          await profileService.updateEmailOrPhone(profileModel: profileModel);
      result.fold((ifLeft) {
        emailChangingLoading.value = false;
        if (isResend) {
          Get.find<AuthenticationController>().loadingResendOtp.value = false;
        }
        showCustomToast(backgroundColor: kred, message: 'something went wrong');
      }, (ifRight) {
        emailChangingLoading.value = false;
        if (isResend) {
          Get.find<AuthenticationController>().loadingResendOtp.value = false;
        }
        checkEmail = email.value;
        if (!isResend) {
          GoRouter.of(context).pushNamed(Routes.otpPage,
              extra: {'email': true, 'route': Routes.editProfile});
        }
      });
    }
  }

  Future<void> updatePhone(BuildContext context,
      [bool isResend = false]) async {
    if (phoneKey.currentState!.validate()) {
      phoneChangingLoading.value = true;
      if (isResend) {
        Get.find<AuthenticationController>().loadingResendOtp.value = true;
      }
      String finalPhone = '+91';
      finalPhone += phone.value;
      ProfileModel profileModel = ProfileModel(phoneNumber: finalPhone);
      final result =
          await profileService.updateEmailOrPhone(profileModel: profileModel);
      result.fold((left) {
        showCustomToast(backgroundColor: kred, message: 'something went wrong');
        phoneChangingLoading.value = false;
        if (isResend) {
          Get.find<AuthenticationController>().loadingResendOtp.value = false;
        }
      }, (right) {
        phoneChangingLoading.value = false;
        if (isResend) {
          Get.find<AuthenticationController>().loadingResendOtp.value = false;
        }
        checkPhone = phone.value;
        if (!isResend) {
          GoRouter.of(context).pushNamed(Routes.otpPage,
              extra: {'email': false, 'route': Routes.editProfile});
        }
      });
    }
  }

  void emailOtp(BuildContext context, {required String emailOtp}) async {
    otpChangingLoading.value = true;
    ProfileModel profileModel = ProfileModel(email: email.value, otp: emailOtp);
    final result =
        await profileService.emailAndPhoneOtp(profileModel: profileModel);
    result.fold((ifLeft) {
      otpChangingLoading.value = false;
      Get.find<AuthenticationController>().otpController.clear();
      showCustomToast(
        backgroundColor: kred,
        message: 'Invalid OTP. Please enter a valid OTP.',
      );
    }, (ifRight) {
      Get.find<AuthenticationController>().otpController.clear();
      showCustomToast(message: 'Successfully updated');

      GoRouter.of(context).pop();
      otpChangingLoading.value = false;
    });
  }

  phoneOtp(BuildContext context, {required String phoneOtp}) async {
    otpChangingLoading.value = true;
    String finalPhone = '+91';
    finalPhone += phone.value;
    ProfileModel profileModel =
        ProfileModel(phoneNumber: finalPhone, otp: phoneOtp);

    final result =
        await profileService.emailAndPhoneOtp(profileModel: profileModel);
    result.fold((ifLeft) {
      Get.find<AuthenticationController>().otpController.clear();
      showCustomToast(
          backgroundColor: kred, message: ifLeft.message ?? errorMessage);
      otpChangingLoading.value = false;
    }, (ifRight) {
      otpChangingLoading.value = false;
      Get.find<AuthenticationController>().otpController.clear();
      showCustomToast(message: 'Successfully updated');
      GoRouter.of(context).pop();
    });
  }

  clearData() {
    ///get datas to these varibales
    name = ''.obs;
    email = ''.obs;
    phone = ''.obs;
    image = ''.obs;

    ///check the initial data changed or not in ui using these varibales
    checkName = '';
    checkEmail = '';
    checkPhone = '';

    userPhone.clear();
    userMail.clear();
    userName.clear();
  }
}
