// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/success_response_model/success_response_model.dart';
import 'package:bizkit/core/routes/route_generator.dart';
import 'package:bizkit/module/biz_card/domain/model/contact/add_new_contact/add_new_contact.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:contacts_service/contacts_service.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactFetchService {
  // Future<Either<Failure, List<Contact>>> getContactsList() async {
  //   List<Contact> contactsList = [];
  //   try {
  //     // check permission
  //     PermissionStatus permissionStatus = await Permission.contacts.status;
  //     log('permission ===> (  ${permissionStatus.name}  )');
  //     // if permission is not granted ask for permission
  //     if (permissionStatus != PermissionStatus.granted) {
  //       permissionStatus = await getContactPermission();
  //     }
  //     if (permissionStatus == PermissionStatus.granted) {
  //       // fetch contacts if granted
  //       contactsList = await ContactsService.getContacts();
  //       return Right(contactsList);
  //     } else {
  //       if (permissionStatus == PermissionStatus.denied) {
  //         log('permission denied');
  //         return Left(Failure(message: 'permission denied'));
  //       } else if (permissionStatus == PermissionStatus.permanentlyDenied) {
  //         final success = await openAppSettings();
  //         // fetch contacts if granted
  //         if (success) {
  //           contactsList = await ContactsService.getContacts();
  //           return Right(contactsList);
  //         }
  //         return Left(Failure(message: 'permission denied permentanly'));
  //       } else {
  //         return Left(Failure(message: 'something went wrong'));
  //       }
  //     }
  //   } catch (e) {
  //     log('exception => ( $e )');
  //     return Left(Failure(message: e.toString()));
  //   }
  // }

  Future<Either<Failure, List<Contact>>> getContactsList() async {
    List<Contact> contactsList = [];
    try {
      PermissionStatus permissionStatus = await Permission.contacts.status;
      log('permission ===> (  ${permissionStatus.name}  )');

      if (permissionStatus != PermissionStatus.granted) {
        permissionStatus = await getContactPermission();
      }

      if (permissionStatus == PermissionStatus.granted) {
        contactsList = await ContactsService.getContacts();
        return Right(contactsList);
      } else if (permissionStatus == PermissionStatus.permanentlyDenied) {
        bool userOpenedSettings = await showPermissionDialog();
        if (userOpenedSettings) {
          permissionStatus = await Permission.contacts.status;
          if (permissionStatus == PermissionStatus.granted) {
            contactsList = await ContactsService.getContacts();
            return Right(contactsList);
          }
        }
        return Left(Failure(message: 'Permission denied permanently'));
      } else {
        return Left(Failure(message: 'Something went wrong'));
      }
    } catch (e) {
      log('Exception => ( $e )');
      return Left(Failure(message: e.toString()));
    }
  }

  Future<bool> showPermissionDialog() async {
    return await showDialog<bool>(
          context: navigatorKey.currentContext!,
          builder: (context) => const PermissionRequiredDialog(
            permission: "Contacts",
          ),
        ) ??
        false;
  }

  static Future<PermissionStatus> getContactPermission() async {
    PermissionStatus permission = await Permission.contacts.status;
    if (permission != PermissionStatus.granted &&
        permission != PermissionStatus.permanentlyDenied) {
      PermissionStatus permissionStatus = await Permission.contacts.request();
      return permissionStatus;
    } else {
      return permission;
    }
  }

  Future<void> saveContact(
      String name, String? phoneNumber, String? email) async {
    // Check for permissions (Android only)
    // check permission
    PermissionStatus permissionStatus = await Permission.contacts.status;
    log('permission ===> (  ${permissionStatus.name} )');
    // if permission is not granted ask for permission
    if (permissionStatus != PermissionStatus.granted) {
      permissionStatus = await getContactPermission();
    }
    if (permissionStatus == PermissionStatus.granted) {
      Contact newContact = Contact(
        givenName: name,
        phones: phoneNumber != null
            ? [Item(label: "mobile", value: phoneNumber)]
            : null,
        emails: email != null ? [Item(label: "work", value: email)] : null,
      );
      await ContactsService.addContact(newContact);
    } else {
      // Handle permission denial (optional)
      print("Permission to access contacts denied.");
    }
  }

  Future<Either<Failure, SuccessResponseModel>> addNewContact({
    required AddNewContact addNewContact,
  }) async {
    try {
      PermissionStatus permissionStatus = await Permission.contacts.status;
      log('permission ===> (  ${permissionStatus.name} )');
      // if permission is not granted ask for permission
      if (permissionStatus != PermissionStatus.granted) {
        permissionStatus = await getContactPermission();
      }
      if (permissionStatus == PermissionStatus.granted) {
        Contact newContact = Contact(
          givenName: addNewContact.name,
          company: addNewContact.companyName,
          phones: addNewContact.phoneNumber != null
              ? [Item(label: "mobile", value: addNewContact.phoneNumber)]
              : null,
          emails: addNewContact.email != null
              ? [Item(label: "email", value: addNewContact.email)]
              : null,
        );
        await ContactsService.addContact(newContact);
        log("Contact added");
        return Right(
            SuccessResponseModel(message: 'Contact added in your phone'));
      } else {
        log("Permission to access contacts denied.");
        return Left(Failure(message: 'No permission to save contact'));
      }
    } catch (e) {
      log("addNewContact catch error.");
      return Left(Failure(message: 'something went wrong'));
    }
  }
}

class PermissionRequiredDialog extends StatelessWidget {
  final String permission;
  const PermissionRequiredDialog({
    super.key,
    required this.permission,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Permission Required",
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(fontSize: 15.sp),
          ),
          GestureDetector(
            onTap: () {
              GoRouter.of(context).pop(false);
            },
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: kblack,
              child: Icon(
                Icons.close,
                color: kwhite,
                size: 17,
              ),
            ),
          )
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(settingsPermission),
          adjustHieght(6.h),
          Text(
              "$permission permission is permanently denied. Please enable it in settings.",
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(color: kGreyNormal)),
        ],
      ),
      actions: [
        EventButton(
          width: double.infinity,
          onTap: () async {
            await openAppSettings();
            GoRouter.of(context).pop(true);
          },
          text: 'Open Settings',
          showGradiant: false,
          textColr: kwhite,
        )
      ],
    );
  }
}
