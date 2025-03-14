class MarkedBy {
  final String? name;
  final String? profilePicture;
  final String? designation;

  MarkedBy({
    this.name,
    this.profilePicture,
    this.designation,
  });

  factory MarkedBy.fromJson(Map<String, dynamic> json) {
    return MarkedBy(
      name: json['name'] as String?,
      profilePicture: json['profile_picture'] as String?,
      designation: json['designation'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'profile_picture': profilePicture,
      'designation': designation,
    };
  }
}
