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

  Map<String, dynamic> toJson() => _$DocumentToJson(this);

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
