


class NewTokenChipModel {
  final String id;
  final String? imageUrl;
  final String firstName;
  final String lastName;

  NewTokenChipModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.imageUrl,
  });

  String get fullName => "$firstName $lastName";
}