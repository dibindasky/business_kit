import 'package:bizkit/utils/constants/constant.dart';

class Failure {
  String? message;
  dynamic data;

  Failure({this.message, this.data});

  factory Failure.fromError([Map<String, dynamic>? json]) => Failure(
      data: json,
      message: (json?['error'] as String?) ??
          (json?['message'] as String?) ??
          errorMessage);
}
