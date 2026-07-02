class StreamModel {
  const StreamModel({
    required this.id,
    required this.name,
    required this.image,
    this.avatarUrl,
    required this.countryFlag,
    required this.viewers,
  });

  final String id;
  final String name;
  final String image;
  final String? avatarUrl;
  final String countryFlag;
  final String viewers;
}