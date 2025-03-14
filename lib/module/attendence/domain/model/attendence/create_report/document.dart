import 'package:json_annotation/json_annotation.dart';

part 'document.g.dart';

@JsonSerializable()
class Document {
  String? document;
  @JsonKey(name: 'document_type')
  String? documentType;

  Document({this.document, this.documentType});

  factory Document.fromJson(Map<String, dynamic> json) {
    return _$DocumentFromJson(json);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    if (document != null && document!.isNotEmpty) data['document'] = document;
    if (documentType != null && documentType!.isNotEmpty)
      data['document_type'] = documentType;

    return data;
  }

  Document copyWith({
    String? document,
    String? documentType,
  }) {
    return Document(
      document: document ?? this.document,
      documentType: documentType ?? this.documentType,
    );
  }
}
