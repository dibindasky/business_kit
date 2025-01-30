import 'package:bizkit/service/secure_storage/local_storage.dart';

class LocalStoragePreference {
  static const String _userName = 'user_name_key';
  static const String _lastUsedModule = 'module_last_used';
  static const String _employeeId = 'employee_id';

  static void setName(String name) async {
    await LocalStorageService.setString(_userName, name);
  }

  static Future<String> getName() async {
    final name = await LocalStorageService.getString(_userName);
    return name ?? '';
  }

  static Future<void> setLastUsedModule(String module) async {
    await LocalStorageService.setString(_lastUsedModule, module);
  }

  static Future<String?> getLastUsedModule() async {
    final module = await LocalStorageService.getString(_lastUsedModule);
    return module;
  }

  static Future<void> setEmpId(String id) async {
    await LocalStorageService.setString(_employeeId, id);
  }

  static Future<String> getEmpId() async {
    final id = await LocalStorageService.getString(_employeeId);
    return id ?? '';
  }
}
