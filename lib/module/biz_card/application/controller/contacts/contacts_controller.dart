import 'dart:convert';
import 'package:bizkit/module/biz_card/data/local_storage/local_storage_preference.dart';
import 'package:bizkit/module/biz_card/data/service/contact/contact_service.dart';
import 'package:bizkit/module/biz_card/data/sqflite/contacts/contact_local_service.dart';
import 'package:bizkit/module/biz_card/domain/model/contact/get_contact_responce_model/contact.dart';
import 'package:bizkit/module/biz_card/domain/model/contact/share_card_contact/share_card_contact.dart';
import 'package:bizkit/module/biz_card/domain/model/contact/share_card_contact/share_card_contact_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:bizkit/module/biz_card/domain/repository/service/contact/contact_repo.dart';
import 'package:bizkit/module/biz_card/domain/repository/sqflite/contact_local_repo.dart';
import 'package:bizkit/packages/contacts/contacts_fetch.dart';
import 'package:bizkit/module/biz_card/domain/model/contact/get_contact_model/get_contact_model.dart';
import 'package:contacts_service/contacts_service.dart';
import 'package:go_router/go_router.dart';

class ContactsController extends GetxController {
  // Observables
  var contactList = <ContactModel>[].obs;
  var contactFilteredList = <ContactModel>[].obs;
  var isLoading = false.obs;
  var searchLoading = false.obs;
  var fetchingLoading = false.obs;
  var firstLoading = false.obs;
  var hasError = false.obs;
  var message = ''.obs;

  /// loader for card sharing to contacts list
  RxBool cardSharingLoading = false.obs;

  /// model used to share the card to contacts
  Rx<ShareCardContactModel> shareCardContactModel = ShareCardContactModel().obs;

  /// for actions from device
  ContactFetchService contactFetchFeature = ContactFetchService();

  /// for api services
  ContactsRepo contactService = ContactService();

  /// for local db sqflite
  ContactLocalRepo contactLocalService = ContactLocalService();

  @override
  void onInit() {
    super.onInit();
    getConnections();
  }

  // Search contacts
  void searchContact(String query) {
    update(['share_contact']);
    if (contactFilteredList.isEmpty) {
      return;
    }
    searchLoading.value = true;
    update(['share_contact']);
    if (query.isEmpty) {
      contactList.value = contactFilteredList;
      searchLoading.value = false;
      update(['share_contact']);
      return;
    }
    final filtered = contactFilteredList.where((element) {
      if (element.name != null &&
          element.name!.toLowerCase().contains(query.toLowerCase())) {
        return true;
      }
      if (element.email != null &&
          element.email!.toLowerCase().contains(query.toLowerCase())) {
        return true;
      }
      if (element.phoneNumber != null && element.phoneNumber!.contains(query)) {
        return true;
      }
      return false;
    }).toList();
    contactList.value = filtered;
    searchLoading.value = false;
    update(['share_contact']);
  }

  Future<void> checkContactInLocalAndCallFetch() async {
    final fetched = await LocalStoragePreferenceCard.getContactsFetchedOrNot();
    print("checkContactInLocalAndCallFetch   -> $fetched");
    if (fetched) {
      await getConnectionsFromSqlTable();
    } else {
      await getConnections();
    }
  }

  /// check contacts fetching happend before or not and fetch if not else get data form local db
  Future<void> getConnections([bool refresh = false]) async {
    // LocalStoragePreferenceCard.setContactsFetchedOrNot(false);
    try {
      fetchingLoading.value = true;
      searchLoading.value = true;
      update(['share_contact']);
      if (refresh) {
        await fetchCheckAndSave(refresh);
        return;
      }
      final fetched =
          await LocalStoragePreferenceCard.getContactsFetchedOrNot();
      if (fetched) {
        // weekly once fetching contacts
        final date = await LocalStoragePreferenceCard.getContactsFetchedDate();
        if (date != null) {
          final lastFetchedDate = DateTime.parse(date);
          final currentDate = DateTime.now();
          final difference = currentDate.difference(lastFetchedDate).inDays;
          if (difference < 7) {
            await fetchCheckAndSave(refresh);
            return;
          }
        }
        await getConnectionsFromSqlTable();
      } else {
        if (await LocalStoragePreferenceCard.getContactsFirstFetchedOrNot()) {
          firstLoading.value = true;
          update(['share_contact']);
        }
        await fetchCheckAndSave(refresh);
      }
    } catch (e) {
      return;
    }
  }

  /// fetch contacts and check for connection save it
  Future<void> fetchCheckAndSave([bool refresh = false]) async {
    if (refresh) {
      fetchingLoading.value = true;
      update(['share_contact']);
    }
    List<String> phoneNumbers = [];

    /// contact list form device
    final contactList = await fetchContactsFromDevice();
    for (var contact in contactList) {
      phoneNumbers
          .addAll(contact.phones?.map((e) => e.value ?? '').toList() ?? []);
    }

    /// bizkit users list after search with server
    List<ContactModel> bizkitUsers =
        await checkContactsWithMainServer(phoneNumbers: phoneNumbers);

    /// add the bizkit users find from server using contact
    if (bizkitUsers.isNotEmpty) {
      for (var x in bizkitUsers) {
        await contactLocalService.removeExistingContactAndAddAsNew(contact: x);
      }
    }
    for (var contact in contactList) {
      if (contact.phones?.isNotEmpty ?? false) {
        for (var phone in contact.phones!) {
          if (!bizkitUsers.any((z) => z.phoneNumber == phone.value)) {
            await contactLocalService
                .addContactToLocalStorageIfNotPresentInStorage(
              contact: ContactModel(
                  phoneNumber: phone.value
                      ?.replaceAll('+91 ', '')
                      .replaceAll('+91', '')
                      .replaceAll(' ', ''),
                  name: contact.displayName ?? '',
                  profilePicture: contact.avatar != null
                      ? base64Encode(contact.avatar!)
                      : null,
                  email: contact.emails != null && contact.emails!.isNotEmpty
                      ? (contact.emails?.first.value)
                      : ''),
            );
          }
        }
      }
    }
    // LocalStoragePreferenceCard.setContactsFetchedOrNot(true);
    LocalStoragePreferenceCard.setContactsFetchedDate(
        DateTime.now().toString());
    await getConnectionsFromSqlTable();
  }

  /// get connections from local db
  Future<void> getConnectionsFromSqlTable() async {
    try {
      fetchingLoading.value = true;
      update(['share_contact']);
      final result = await contactLocalService.getContactFromLocalStorage();
      result.fold((l) => null, (r) {
        contactFilteredList.value = r;
        contactList.value = r;
      });
      fetchingLoading.value = false;
      firstLoading.value = false;
    } catch (e) {
      fetchingLoading.value = false;
      firstLoading.value = false;
      return;
    }
    update(['share_contact']);
  }

  /// get contacts form device
  Future<List<Contact>> fetchContactsFromDevice() async {
    try {
      List<Contact> contacts = [];
      final result = await contactFetchFeature.getContactsList();
      result.fold((l) => null, (r) => contacts = r);
      await LocalStoragePreferenceCard.setContactsFetchedOrNot(true);
      await LocalStoragePreferenceCard.setContactsFirstFetchedOrNot(false);
      return contacts;
    } catch (e) {
      firstLoading.value = false;
      update(['share_contact']);
      return [];
    }
  }

  /// check contacts with server
  Future<List<ContactModel>> checkContactsWithMainServer(
      {required List<String> phoneNumbers}) async {
    try {
      List<ContactModel> contacts = <ContactModel>[];
      final result = await contactService.getBizkitUserByContact(
          getContactModel: GetContactModel(phoneNumbers: phoneNumbers));
      result.fold((l) => null, (r) {
        contacts = r.results ?? <ContactModel>[];
      });
      return contacts;
    } catch (e) {
      firstLoading.value = false;
      update(['share_contact']);
      return [];
    }
  }

  /// share card to contacts list
  void shareCardToContacts(BuildContext context,
      {required String cardId}) async {
    if (shareCardContactModel.value.contacts?.isEmpty ?? true) {
      showCustomToast(
          message: 'Choose atleast one contact', backgroundColor: kred);
      return;
    }
    cardSharingLoading.value = true;
    update(['share_contact']);
    final result = await contactService.shareBizcardToContacts(
        shareCardContactModel:
            shareCardContactModel.value.copyWith(cardId: cardId));

    result.fold((l) {
      showCustomToast(message: 'Failed to share Card', backgroundColor: kred);
    }, (r) => showCustomToast(message: 'Card Shared Successfully'));
    cardSharingLoading.value = false;
    shareCardContactModel.value = ShareCardContactModel();
    update(['share_contact']);
    // ignore: use_build_context_synchronously
    GoRouter.of(context).pop();
  }

  /// add or remove to List for sharing
  void addOrRemoveContactToList(
      {required ContactModel model, required bool selected}) {
    shareCardContactModel.value.contacts ??= [];
    if (selected) {
      shareCardContactModel.value.contacts!.removeWhere(
          (e) => e.email == model.email && e.phoneNumber == model.phoneNumber);
    } else {
      shareCardContactModel.value.contacts!.add(ShareCardContact(
          email: model.email ?? '', phoneNumber: model.phoneNumber ?? ''));
    }
    update(['share_contact']);
  }
}
